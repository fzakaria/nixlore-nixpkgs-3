From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolibarr ERP CRM 18.0.0 through 24.0.4 Authentication Bypass via Google OAuth Callback
Date: Sat, 02 Jan 2027 13:49:01 +0000
Message-ID: <610603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610603
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0046)

## [CVE-2026-162901](https://tracker.security.nixos.org/suggestions/by-id/103995) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162901))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Dolibarr ERP CRM 18.0.0 through 24.0.4 Authentication Bypass via Google OAuth Callback**
Dolibarr ERP CRM 18.0.0 through 24.0.4 contains an authentication bypass vulnerability in google_oauthcallback.php that reads the id_token email claim without checking it exists. Unauthenticated attackers with any accepted Google account can supply a state parameter omitting the email scope, causing User::fetch() with an empty email to log them in as the single user, normally the administrator.

### References

- https://github.com/Dolibarr/dolibarr/pull/44649 (`patch`, `issue-tracking`)
- https://github.com/Dolibarr/dolibarr/commit/63c7ba0bb70d488dbd07141dc7bfcc3e43e83edd (`patch`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/user/class/user.class.php#L620-L650 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/core/modules/oauth/google_oauthcallback.php#L105-L113 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/core/modules/oauth/google_oauthcallback.php#L294-L302 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/core/modules/oauth/google_oauthcallback.php#L355-L368 (`technical-description`)
- [VulnCheck Advisory: Dolibarr ERP CRM 18.0.0 through 24.0.4 Authentication Bypass via Google OAuth Callback](https://www.vulncheck.com/advisories/dolibarr-erp-crm-18.0.0-through-24.0.4-authentication-bypass-via-google-oauth-callback) (`third-party-advisory`)

## Affected packages

- `dolibarr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dolibarr+in%3Atitle))
  - 24.0.4@master
  - 24.0.3@release-26.11

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610603
