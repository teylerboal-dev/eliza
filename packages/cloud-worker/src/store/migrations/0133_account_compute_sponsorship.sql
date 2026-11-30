ALTER TABLE grants
  ADD COLUMN complimentary_compute_user text REFERENCES accounts (key),
  ADD CONSTRAINT grants_account_compute_terms CHECK (
    complimentary_compute_user IS NULL OR (plan_key = 'pro_monthly' AND effective_until IS NULL AND code_key IS NULL)
  );

CREATE UNIQUE INDEX grants_account_compute_owner ON grants (organization_id, complimentary_compute_user)
  WHERE complimentary_compute_user IS NOT NULL;
