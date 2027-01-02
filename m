From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bichon 2.1.0 before 2.5.0 Two-Factor Authentication Bypass via mfa/enroll
Date: Sat, 02 Jan 2027 13:45:11 +0000
Message-ID: <610579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610579
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0022)

## [CVE-2026-162581](https://tracker.security.nixos.org/suggestions/by-id/103346) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162581))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Bichon 2.1.0 before 2.5.0 Two-Factor Authentication Bypass via mfa/enroll**
Bichon 2.1.0 before 2.5.0 contains a two-factor authentication bypass vulnerability that allows attackers with a valid access token to disable TOTP by re-enrolling without the current authenticator code. Attackers can send POST requests to /api/v1/mfa/enroll, which calls set_totp_secret() to replace the secret and disable TOTP, then log in with the account password alone.

### References

- [bichon 2.5.0 Release Notes](https://github.com/rustmailer/bichon/releases/tag/2.5.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-2fv8-f499-fh7f)](https://github.com/rustmailer/bichon/security/advisories/GHSA-2fv8-f499-fh7f) (`vendor-advisory`)
- https://github.com/rustmailer/bichon/commit/df5dd65567de6f0fd02957ea0e9a54d355ac2978 (`patch`)
- https://github.com/rustmailer/bichon/blob/2.4.10/crates/core/src/users/mod.rs#L674-L685 (`technical-description`)
- https://github.com/rustmailer/bichon/blob/2.4.10/crates/server/src/rest/api/mfa.rs#L55-L70 (`technical-description`)
- [VulnCheck Advisory: Bichon 2.1.0 before 2.5.0 Two-Factor Authentication Bypass via mfa/enroll](https://www.vulncheck.com/advisories/bichon-2.1.0-before-2.5.0-two-factor-authentication-bypass-via-mfa-enroll) (`third-party-advisory`)

## Affected packages

- `bichon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bichon+in%3Atitle))
  - 2.4.6@master
  - 2.4.4@release-26.11

## Affected package maintainers

@pyrox0

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610579
