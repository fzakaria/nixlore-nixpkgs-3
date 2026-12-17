From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BookStack before 26.12.1 Incorrect Authorization via Shelf Copy-Permissions Action
Date: Thu, 17 Dec 2026 12:38:34 +0000
Message-ID: <603734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603734
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4058)

## [CVE-2026-154349](https://tracker.security.nixos.org/suggestions/by-id/95055) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154349))

**7.0 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:H/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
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
- Modified Privileges Required (MPR): High (H)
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

**BookStack before 26.12.1 Incorrect Authorization via Shelf Copy-Permissions Action**
BookStack before 26.12.1 contains an incorrect authorization vulnerability in PermissionsUpdater::updateBookPermissionsFromShelf() that checks only RestrictionsManage, not View, on shelf books. Authenticated users with permission-management rights can POST to /shelves/{slug}/copy-permissions to overwrite hidden books' restrictions and gain read access to them.

### References

- https://www.bookstackapp.com/blog/bookstack-release-v26-12-1/ (`vendor-advisory`)
- [BookStack v26.12.1 Release Notes](https://github.com/BookStackApp/BookStack/releases/tag/v26.12.1) (`release-notes`)
- https://github.com/BookStackApp/BookStack/commit/be62c310a52d53944395459b10ab5511f4e31873 (`patch`)
- https://github.com/BookStackApp/BookStack/blob/v26.12/app/Entities/Tools/PermissionsUpdater.php#L144-L161 (`technical-description`)
- [VulnCheck Advisory: BookStack before 26.12.1 Incorrect Authorization via Shelf Copy-Permissions Action](https://www.vulncheck.com/advisories/bookstack-before-26.12.1-incorrect-authorization-via-shelf-copy-permissions-action) (`third-party-advisory`)

## Affected packages

- `bookstack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bookstack+in%3Atitle))
  - 26.09.3@master
  - 26.09.3@release-26.05
  - 26.09.3@release-26.11

## Affected package maintainers

@savyajha

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603734
