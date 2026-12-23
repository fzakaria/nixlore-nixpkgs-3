From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU LibreDWG 0.14 before 0.15 Use-After-Free via dwg_add_* API Functions
Date: Wed, 23 Dec 2026 14:49:23 +0000
Message-ID: <606497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606497
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4146)

## [CVE-2026-157263](https://tracker.security.nixos.org/suggestions/by-id/99727) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-157263))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**GNU LibreDWG 0.14 before 0.15 Use-After-Free via dwg_add_* API Functions**
GNU LibreDWG 0.14 before 0.15 contains a use-after-free vulnerability in src/dwg_api.c that allows attackers to crash programs by triggering stale Dwg_Object pointer dereferences in dwg_add_VIEWPORT, dwg_add_LEADER, dwg_add_DIMENSION_*, dwg_add_ATTRIB and dwg_add_Attribute. Attackers can supply a DWG file whose object count forces realloc of the dwg->object array during nested additions, causing freed heap memory reads and crashes in dwgadd or add API consumers.

### References

- [LibreDWG 0.15 Release Notes](https://github.com/LibreDWG/libredwg/releases/tag/0.15) (`release-notes`)
- https://github.com/LibreDWG/libredwg/blob/0.14/src/dwg_api.c#L25825-L25845 (`technical-description`)
- https://github.com/LibreDWG/libredwg/blob/0.14/src/dwg_api.c#L27148-L27162 (`technical-description`)
- [GitHub Security Advisory (GHSA-4cc5-r3qr-m9w3)](https://github.com/LibreDWG/libredwg/security/advisories/GHSA-4cc5-r3qr-m9w3) (`exploit`, `vendor-advisory`)
- https://github.com/LibreDWG/libredwg/commit/90048db968b46516103d4cca9f0bba66e0a7fefb (`patch`)
- [VulnCheck Advisory: GNU LibreDWG 0.14 before 0.15 Use-After-Free via dwg_add_* API Functions](https://www.vulncheck.com/advisories/gnu-libredwg-0.14-before-0.15-use-after-free-via-dwg-add-api-functions) (`third-party-advisory`)

## Affected packages

- `libredwg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libredwg+in%3Atitle))
  - 0.15@master
  - 0.13.4.8200@release-26.05
  - 0.14@release-26.11
- `python313Packages.libredwg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.libredwg+in%3Atitle))
  - 0.15@master
  - 0.13.4.8200@release-26.05
  - 0.14@release-26.11
- `python314Packages.libredwg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.libredwg+in%3Atitle))
  - 0.15@master
  - 0.13.4.8200@release-26.05
  - 0.14@release-26.11

## Affected package maintainers

@thorstenweber83

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606497
