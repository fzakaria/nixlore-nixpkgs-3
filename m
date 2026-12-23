From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cdrkit through 1.1.11 isoinfo Global Buffer Overflow via Rock Ridge SL Records
Date: Wed, 23 Dec 2026 14:49:16 +0000
Message-ID: <606496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606496
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4145)

## [CVE-2026-158267](https://tracker.security.nixos.org/suggestions/by-id/99695) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158267))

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

**Cdrkit through 1.1.11 isoinfo Global Buffer Overflow via Rock Ridge SL Records**
Cdrkit through 1.1.11 contains a global buffer overflow vulnerability in the parse_rr() function of isoinfo that allows attackers to overwrite global data by supplying oversized Rock Ridge SL symlink components. Attackers can craft an ISO 9660 image with excessive SL components, including CE continuation records, overflowing the 2048-byte xname buffer when listed with isoinfo -R to corrupt program state or crash isoinfo.

### References

- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1157788 (`issue-tracking`)
- https://salsa.debian.org/debian/cdrkit/-/blob/upstream/1.1.11/genisoimage/diag/isoinfo.c#L424-L470 (`technical-description`)
- [VulnCheck Advisory: Cdrkit through 1.1.11 isoinfo Global Buffer Overflow via Rock Ridge SL Records](https://www.vulncheck.com/advisories/cdrkit-through-1.1.11-isoinfo-global-buffer-overflow-via-rock-ridge-sl-records) (`third-party-advisory`)

## Affected packages

- `cdrkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cdrkit+in%3Atitle))
  - 1.1.11-4@master
  - 1.1.11-4@release-26.05
  - 1.1.11-4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606496
