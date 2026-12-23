From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cdrkit through 1.1.11 isoinfo Out-of-Bounds Read via Rock Ridge CE Offset
Date: Wed, 23 Dec 2026 14:49:50 +0000
Message-ID: <606503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606503
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4152)

## [CVE-2026-158266](https://tracker.security.nixos.org/suggestions/by-id/99820) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158266))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**cdrkit through 1.1.11 isoinfo Out-of-Bounds Read via Rock Ridge CE Offset**
cdrkit through 1.1.11 contains an out-of-bounds read vulnerability in the isoinfo parse_rr() function that trusts unvalidated Rock Ridge CE continuation offset and size values. Attackers can supply a crafted ISO 9660 image that, when processed with isoinfo -R, reads beyond a 2048-byte stack buffer, crashing isoinfo or disclosing adjacent memory.

### References

- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1157788 (`issue-tracking`)
- https://salsa.debian.org/debian/cdrkit/-/blob/upstream/1.1.11/genisoimage/diag/isoinfo.c#L413-L418 (`technical-description`)
- https://salsa.debian.org/debian/cdrkit/-/blob/upstream/1.1.11/genisoimage/diag/isoinfo.c#L475-L485 (`technical-description`)
- [VulnCheck Advisory: cdrkit through 1.1.11 isoinfo Out-of-Bounds Read via Rock Ridge CE Offset](https://www.vulncheck.com/advisories/cdrkit-through-1.1.11-isoinfo-out-of-bounds-read-via-rock-ridge-ce-offset) (`third-party-advisory`)

## Affected packages

- `cdrkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cdrkit+in%3Atitle))
  - 1.1.11-4@master
  - 1.1.11-4@release-26.05
  - 1.1.11-4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606503
