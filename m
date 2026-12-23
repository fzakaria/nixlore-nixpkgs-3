From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cdrkit through 1.1.11 icedax Heap Buffer Overflow via CDDB Disc Title
Date: Wed, 23 Dec 2026 14:48:38 +0000
Message-ID: <606490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606490
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4139)

## [CVE-2026-158269](https://tracker.security.nixos.org/suggestions/by-id/99612) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158269))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**cdrkit through 1.1.11 icedax Heap Buffer Overflow via CDDB Disc Title**
cdrkit through 1.1.11 contains a heap buffer overflow vulnerability in the process_cddb_titles() function of icedax that allows remote attackers to overwrite heap memory via unbounded strcat of DTITLE lines. Attackers controlling or intercepting the unencrypted CDDBP server connection can return multiple long DTITLE lines during disc ripping to write attacker-chosen data past the global.disctitle heap block.

### References

- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1157786 (`issue-tracking`)
- https://salsa.debian.org/debian/cdrkit/-/blob/upstream/1.1.11/icedax/toc.c#L944-L958 (`technical-description`)
- [VulnCheck Advisory: cdrkit through 1.1.11 icedax Heap Buffer Overflow via CDDB Disc Title](https://www.vulncheck.com/advisories/cdrkit-through-1.1.11-icedax-heap-buffer-overflow-via-cddb-disc-title) (`third-party-advisory`)

## Affected packages

- `cdrkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cdrkit+in%3Atitle))
  - 1.1.11-4@master
  - 1.1.11-4@release-26.05
  - 1.1.11-4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606490
