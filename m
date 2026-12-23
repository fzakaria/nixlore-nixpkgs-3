From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomacs 3.22.0-rc.2 before 3.22.6 and 3.23.1 through 3.23.5 Heap Buffer Overflow via loadROH
Date: Wed, 23 Dec 2026 14:47:57 +0000
Message-ID: <606485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606485
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4134)

## [CVE-2026-156764](https://tracker.security.nixos.org/suggestions/by-id/98568) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156764))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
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

**nomacs 3.22.0-rc.2 before 3.22.6 and 3.23.1 through 3.23.5 Heap Buffer Overflow via loadROH**
nomacs 3.22.0-rc.2 before 3.22.6 and 3.23.1 through 3.23.5 contains a heap-based buffer overflow in DkBasicLoader::loadROH() that allocates a single byte instead of a full pixel array. Attackers can supply a crafted ROH file of at least 21,376,000 bytes that, when opened, writes file-derived bytes past the heap allocation and crashes the application.

### References

- [nomacs 3.22.6 Release Notes](https://github.com/nomacs/nomacs/releases/tag/3.22.6) (`release-notes`)
- https://github.com/nomacs/nomacs/commit/03160c281ad849811f57ccdeeefc6a30785869ad (`patch`)
- https://github.com/nomacs/nomacs/commit/9aed661459e8fec85a8b3533051704601005de03 (`patch`)
- https://github.com/nomacs/nomacs/blob/3.22.5/ImageLounge/src/DkCore/DkBasicLoader.cpp#L605-L624 (`technical-description`)
- [VulnCheck Advisory: nomacs 3.22.0-rc.2 before 3.22.6 and 3.23.1 through 3.23.5 Heap Buffer Overflow via loadROH](https://www.vulncheck.com/advisories/nomacs-3.22.0-rc.2-before-3.22.6-and-3.23.1-through-3.23.5-heap-buffer-overflow-via-loadroh) (`third-party-advisory`)

## Affected packages

- `nomacs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nomacs+in%3Atitle))
  - 3.23.3@master
  - 3.22.1@release-26.05
  - 3.23.3@release-26.11
- `nomacs-qt6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nomacs-qt6+in%3Atitle))
  - 3.23.3@master
  - 3.22.1@release-26.05
  - 3.23.3@release-26.11

## Affected package maintainers

@Mindavi, @ppenguin

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606485
