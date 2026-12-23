From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolibarr before 24.0.5 Missing Authorization via assignsalerepresentative and affectuser Mass Actions
Date: Wed, 23 Dec 2026 14:49:14 +0000
Message-ID: <606495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606495
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4144)

## [CVE-2026-158236](https://tracker.security.nixos.org/suggestions/by-id/99672) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158236))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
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
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Dolibarr before 24.0.5 Missing Authorization via assignsalerepresentative and affectuser Mass Actions**
Dolibarr before 24.0.5 contains a missing authorization vulnerability in htdocs/core/actions_massactions.inc.php that allows authenticated users to modify objects by supplying arbitrary IDs in the toselect[] array. Restricted users can trigger action=assignsalerepresentative or action=affectuser with confirm=yes to assign themselves to any third party or private project, gaining persistent read access to their documents and tasks.

### References

- https://github.com/Dolibarr/dolibarr/pull/44584 (`patch`, `issue-tracking`)
- [dolibarr 24.0.5 Release Notes](https://github.com/Dolibarr/dolibarr/releases/tag/24.0.5) (`release-notes`)
- https://github.com/Dolibarr/dolibarr/commit/3ef310b68f8919010782abfe569d1e69a95b5acb (`patch`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/core/actions_massactions.inc.php#L144-L152 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/core/actions_massactions.inc.php#L1534-L1545 (`technical-description`)
- https://github.com/Dolibarr/dolibarr/blob/24.0.4/htdocs/core/actions_massactions.inc.php#L1702-L1712 (`technical-description`)
- [VulnCheck Advisory: Dolibarr before 24.0.5 Missing Authorization via assignsalerepresentative and affectuser Mass Actions](https://www.vulncheck.com/advisories/dolibarr-before-24.0.5-missing-authorization-via-assignsalerepresentative-and-affectuser-mass-actions) (`third-party-advisory`)

## Affected packages

- `dolibarr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dolibarr+in%3Atitle))
  - 24.0.4@master
  - 23.0.4@release-26.05
  - 24.0.3@release-26.11

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606495
