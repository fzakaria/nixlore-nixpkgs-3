From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: id3lib through 3.8.3 Stack-based Buffer Overflow via Xing VBR Header
Date: Thu, 17 Dec 2026 12:31:20 +0000
Message-ID: <603673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603673
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3999)

## [CVE-2003-20002](https://tracker.security.nixos.org/suggestions/by-id/93082) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2003-20002))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**id3lib through 3.8.3 Stack-based Buffer Overflow via Xing VBR Header**
id3lib through 3.8.3 contains a stack-based buffer overflow in Mp3Info::Parse() because VBR_HEADER_MAX_SIZE is miscomputed, making the vbrheaderdata array too small. Attackers can supply an MP3 file with all four Xing flags set, opened via ID3_Tag::Link(), to write file-controlled bytes past the buffer and corrupt stack memory.

### References

- https://id3lib.sourceforge.net/ (`product`)
- https://sourceforge.net/p/id3lib/bugs/126/ (`issue-tracking`)
- https://sourceforge.net/p/id3lib/patches/61/ (`patch`)
- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=608612 (`issue-tracking`)
- https://bugs.launchpad.net/ubuntu/+source/id3lib3.8.3/+bug/444466 (`issue-tracking`)
- https://sources.debian.org/patches/id3lib3.8.3/3.8.3-24/61-fix_vbr_stack_smash.patch/ (`patch`)
- https://sources.debian.org/src/id3lib3.8.3/3.8.3-4.1sarge1/src/mp3_parse.cpp/#L467-L506 (`technical-description`)
- [VulnCheck Advisory: id3lib through 3.8.3 Stack-based Buffer Overflow via Xing VBR Header](https://www.vulncheck.com/advisories/id3lib-through-3.8.3-stack-based-buffer-overflow-via-xing-vbr-header) (`third-party-advisory`)

## Affected packages

- `id3lib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+id3lib+in%3Atitle))
  - 3.8.3@master
  - 3.8.3@release-26.05
  - 3.8.3@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603673
