From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomacs before 3.22.6 and 3.23.1 through 3.23.5 Heap Buffer Overflow via DkTgaLoader::load
Date: Wed, 23 Dec 2026 14:45:26 +0000
Message-ID: <606465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606465
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4115)

## [CVE-2026-156765](https://tracker.security.nixos.org/suggestions/by-id/98068) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156765))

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

**nomacs before 3.22.6 and 3.23.1 through 3.23.5 Heap Buffer Overflow via DkTgaLoader::load**
nomacs before 3.22.6 and 3.23.1 through 3.23.5 contains a heap buffer overflow in DkTgaLoader::load() that fails to bound run-length encoded TGA pixel packets. Attackers can supply a crafted TGA file that, when opened, writes file-controlled pixel data past the heap buffer, crashing nomacs and potentially executing code.

### References

- [nomacs 3.22.6 Release Notes](https://github.com/nomacs/nomacs/releases/tag/3.22.6) (`release-notes`)
- https://github.com/nomacs/nomacs/commit/5cf71c2aa74de6133d24469395ff4608e9fff3f0 (`patch`)
- https://github.com/nomacs/nomacs/commit/f652f2eebcd11ccf12538787e454d35cffc0f19c (`patch`)
- https://github.com/nomacs/nomacs/blob/3.22.5/ImageLounge/src/DkCore/DkBasicLoader.cpp#L2630-L2681 (`technical-description`)
- [VulnCheck Advisory: nomacs before 3.22.6 and 3.23.1 through 3.23.5 Heap Buffer Overflow via DkTgaLoader::load](https://www.vulncheck.com/advisories/nomacs-before-3.22.6-and-3.23.1-through-3.23.5-heap-buffer-overflow-via-dktgaloader-load) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606465
