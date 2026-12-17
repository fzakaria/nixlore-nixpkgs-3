From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RomM before 5.5.0-beta.2 Improper Authentication via OIDC Email Fallback Account Linking
Date: Thu, 17 Dec 2026 12:34:38 +0000
Message-ID: <603689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603689
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4015)

## [CVE-2026-151772](https://tracker.security.nixos.org/suggestions/by-id/93549) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151772))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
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

**RomM before 5.5.0-beta.2 Improper Authentication via OIDC Email Fallback Account Linking**
RomM before 5.5.0-beta.2 contains an improper authentication vulnerability in get_current_active_user_from_openid_token() that links unlinked OIDC identities to existing password accounts by matching email. Attackers can set their account email to a provider user's email to inherit that user's role such as administrator, or use a provider identity with a matching email to hijack password accounts.

### References

- https://github.com/rommapp/romm/pull/5815 (`patch`, `issue-tracking`)
- [romm 5.5.0-beta.2 Release Notes](https://github.com/rommapp/romm/releases/tag/5.5.0-beta.2) (`release-notes`)
- https://github.com/rommapp/romm/commit/c2367176c5d6fa2cb86cfb819dc893498fb8f80f (`patch`)
- https://github.com/rommapp/romm/blob/5.5.0-beta.1/backend/handler/auth/base_handler.py#L758-L781 (`technical-description`)
- https://github.com/rommapp/romm/blob/5.5.0-beta.1/backend/handler/auth/base_handler.py#L814-L831 (`technical-description`)
- [VulnCheck Advisory: RomM before 5.5.0-beta.2 Improper Authentication via OIDC Email Fallback Account Linking](https://www.vulncheck.com/advisories/romm-before-5.5.0-beta.2-improper-authentication-via-oidc-email-fallback-account-linking) (`third-party-advisory`)

## Affected packages

- `romm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+romm+in%3Atitle))
  - 5.4.1@master
  - 5.2.0@release-26.05
  - 5.4.1@release-26.11

## Affected package maintainers

@DenzoNL, @06kellyjac

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603689
