From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Windmill 1.681.0 before 1.902.0 Privilege Reassignment via LIKE Wildcard in Offboarding
Date: Thu, 17 Dec 2026 12:38:57 +0000
Message-ID: <603740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603740
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4064)

## [CVE-2026-154169](https://tracker.security.nixos.org/suggestions/by-id/95435) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154169))

**2.1 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Windmill 1.681.0 before 1.902.0 Privilege Reassignment via LIKE Wildcard in Offboarding**
Windmill 1.681.0 before 1.902.0 contains an improper wildcard neutralization vulnerability in the offboard_user_from_workspace function that reassigns permissioned_as on unrelated users' schedules and triggers. Authenticated attackers with usernames colliding via the underscore LIKE wildcard can have their schedules and triggers run as the reassignment target after an administrator offboards another user.

### References

- https://github.com/windmill-labs/windmill/pull/12905 (`patch`, `issue-tracking`)
- [Windmill v1.902.0 Release Notes](https://github.com/windmill-labs/windmill/releases/tag/v1.902.0) (`release-notes`)
- https://github.com/windmill-labs/windmill/commit/c268d1ee07963f3e51fc2fb8bc71315d29b8e976 (`patch`)
- https://github.com/windmill-labs/windmill/blob/v1.901.0/backend/windmill-api/src/offboarding.rs#L1138-L1190 (`technical-description`)
- [VulnCheck Advisory: Windmill 1.681.0 before 1.902.0 Privilege Reassignment via LIKE Wildcard in Offboarding](https://www.vulncheck.com/advisories/windmill-1.681.0-before-1.902.0-privilege-reassignment-via-like-wildcard-in-offboarding) (`third-party-advisory`)

## Affected packages

- `windmill` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+windmill+in%3Atitle))
  - 1.839.0@master
  - 1.601.1@release-26.05
  - 1.839.0@release-26.11

## Affected package maintainers

@happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603740
