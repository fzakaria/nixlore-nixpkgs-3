From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: py7zr through 1.1.4 Path Traversal via Symlink Race in Concurrent Extraction
Date: Thu, 17 Dec 2026 12:35:59 +0000
Message-ID: <603708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603708
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4033)

## [CVE-2026-152865](https://tracker.security.nixos.org/suggestions/by-id/93973) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152865))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**py7zr through 1.1.4 Path Traversal via Symlink Race in Concurrent Extraction**
py7zr through 1.1.4 contains a path traversal vulnerability that allows attackers to write files outside the extraction directory by exploiting a symlink race between concurrent extraction workers. Attackers can craft multi-folder archives with thousands of symlink entries that pass is_path_valid checks but later resolve outside the destination, creating or overwriting files with the victim's privileges.

### References

- https://github.com/miurahr/py7zr/blob/v1.1.4/py7zr/helpers.py#L352-L380 (`technical-description`)
- https://github.com/miurahr/py7zr/blob/v1.1.4/py7zr/py7zr.py#L1345-L1375 (`technical-description`)
- https://github.com/miurahr/py7zr/blob/v1.1.4/py7zr/py7zr.py#L1440-L1481 (`technical-description`)
- [VulnCheck Advisory: py7zr through 1.1.4 Path Traversal via Symlink Race in Concurrent Extraction](https://www.vulncheck.com/advisories/py7zr-through-1.1.4-path-traversal-via-symlink-race-in-concurrent-extraction) (`third-party-advisory`)

## Affected packages

- `py7zr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+py7zr+in%3Atitle))
  - 1.1.3@master
  - 1.1.3@release-26.05
  - 1.1.3@release-26.11
- `python313Packages.py7zr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.py7zr+in%3Atitle))
  - 1.1.3@master
  - 1.1.3@release-26.05
  - 1.1.3@release-26.11
- `python314Packages.py7zr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.py7zr+in%3Atitle))
  - 1.1.3@master
  - 1.1.3@release-26.05
  - 1.1.3@release-26.11

## Affected package maintainers

@pitkling, @poperigby

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603708
