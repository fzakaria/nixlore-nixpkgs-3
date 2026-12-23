From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starlette-Admin before 1.0.5 Missing Authorization via File Serving Routes
Date: Wed, 23 Dec 2026 14:48:14 +0000
Message-ID: <606487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606487
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4136)

## [CVE-2026-156655](https://tracker.security.nixos.org/suggestions/by-id/98578) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156655))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Starlette-Admin before 1.0.5 Missing Authorization via File Serving Routes**
Starlette-Admin before 1.0.5 contains a missing authorization vulnerability where the AuthMiddleware acts as a single global authentication gate without consulting per-view is_accessible() or per-field can_access_field() checks on file-serving endpoints. Authenticated low-privilege attackers can predict or obtain file keys from serialized field data to directly fetch files belonging to views or records they are not authorized to access, resulting in horizontal privilege escalation and unauthorized file disclosure.

### References

- [Vendor Patch](https://github.com/jowilf/starlette-admin/releases/tag/1.0.5) (`release-notes`, `patch`)
- [Vendor Advisory](https://github.com/jowilf/starlette-admin/security/advisories/GHSA-3j99-vx29-qgmx) (`vendor-advisory`)
- [Vendor Patch Commit](https://github.com/jowilf/starlette-admin/commit/609d31cece87f0d77cf0f06d1c3ebce2aaede018) (`patch`)
- [VulnCheck Advisory: Starlette-Admin before 1.0.5 Missing Authorization via File Serving Routes](https://www.vulncheck.com/advisories/starlette-admin-before-1.0.5-missing-authorization-via-file-serving-routes) (`third-party-advisory`)

## Affected packages

- `python313Packages.starlette-admin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.starlette-admin+in%3Atitle))
  - 1.0.4@master
  - 1.0.1@release-26.05
  - 1.0.4@release-26.11
- `python314Packages.starlette-admin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.starlette-admin+in%3Atitle))
  - 1.0.4@master
  - 1.0.4@release-26.11

## Affected package maintainers

@pbsds

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606487
