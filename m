From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alerta 8.6.0 before 9.1.1 Missing Authorization via permission Decorator
Date: Wed, 23 Dec 2026 14:45:52 +0000
Message-ID: <606470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606470
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4119)

## [CVE-2026-156577](https://tracker.security.nixos.org/suggestions/by-id/98175) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156577))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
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

**Alerta 8.6.0 before 9.1.1 Missing Authorization via permission Decorator**
Alerta 8.6.0 before 9.1.1 contains a missing authorization vulnerability in the permission decorator that lets unauthenticated attackers reach write and admin API routes. When AUTH_REQUIRED and ALLOW_READONLY are enabled, attackers can call routes like DELETE /key/<key> and PUT /perm/<perm_id>, list users, and reset administrator passwords to take over the instance.

### References

- [alerta v9.1.1 Release Notes](https://github.com/alerta/alerta/releases/tag/v9.1.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-6mmw-cxmg-7xx3)](https://github.com/alerta/alerta/security/advisories/GHSA-6mmw-cxmg-7xx3) (`vendor-advisory`)
- https://github.com/alerta/alerta/blob/v9.1.0/alerta/auth/decorators.py#L163-L169 (`technical-description`)
- https://github.com/alerta/alerta/commit/e2eddb1153ff852e463796bb0687fcd3e185c997 (`patch`)
- [VulnCheck Advisory: Alerta 8.6.0 before 9.1.1 Missing Authorization via permission Decorator](https://www.vulncheck.com/advisories/alerta-8.6.0-before-9.1.1-missing-authorization-via-permission-decorator) (`third-party-advisory`)

## Affected packages

- `alerta-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+alerta-server+in%3Atitle))
  - 9.1.0@master
  - 9.0.1@release-26.05
  - 9.1.0@release-26.11

## Affected package maintainers

@eljamm

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606470
