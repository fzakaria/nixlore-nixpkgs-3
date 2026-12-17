From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antiword: security issues < 0.38
Date: Thu, 17 Dec 2026 12:32:27 +0000
Message-ID: <603678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603678
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4004)

## [CVE-2026-151651](https://tracker.security.nixos.org/suggestions/by-id/93168) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151651))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**antiword before 0.38 Out-of-Bounds Read via vSet0SummaryInfo in summary.c**
antiword before 0.38 contains an out-of-bounds read vulnerability in vSet0SummaryInfo() in summary.c that uses unchecked 16-bit offsets as heap buffer indexes. Attackers can supply a crafted Word for DOS document that, when converted, leaks heap memory into title, author or date metadata or crashes antiword.

### References

- [antiword v0.38 Release Notes](https://github.com/grobian/antiword/releases/tag/v0.38) (`release-notes`)
- https://github.com/grobian/antiword/blob/v0.37/summary.c#L456-L481 (`technical-description`)
- https://github.com/grobian/antiword/commit/7c836f020b9674d80f4138e25001fa398ca01541 (`patch`)
- [VulnCheck Advisory: antiword before 0.38 Out-of-Bounds Read via vSet0SummaryInfo in summary.c](https://www.vulncheck.com/advisories/antiword-before-0.38-out-of-bounds-read-via-vset0summaryinfo-in-summary-c) (`third-party-advisory`)

## [CVE-2026-151650](https://tracker.security.nixos.org/suggestions/by-id/93715) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151650))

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

**Antiword before 0.38 Out-of-Bounds Read via vGet6Stylesheet and vGet8Stylesheet**
Antiword before 0.38 contains an out-of-bounds read vulnerability in vGet6Stylesheet() and vGet8Stylesheet() in stylesheet.c that reads STSHI header and STD record fields without checking the lcbStshf-sized buffer bounds. Attackers can supply a crafted Word 6/7 or Word 97 document that, when converted, causes heap buffer over-reads and crashes antiword with a segmentation fault.

### References

- [antiword v0.38 Release Notes](https://github.com/grobian/antiword/releases/tag/v0.38) (`release-notes`)
- https://github.com/grobian/antiword/blob/v0.37/stylesheet.c#L444-L478 (`technical-description`)
- https://github.com/grobian/antiword/blob/v0.37/stylesheet.c#L645-L662 (`technical-description`)
- https://github.com/grobian/antiword/commit/9c9c15828cc2bf2cdf0504b56602ba706d7e7261 (`patch`)
- [VulnCheck Advisory: Antiword before 0.38 Out-of-Bounds Read via vGet6Stylesheet and vGet8Stylesheet](https://www.vulncheck.com/advisories/antiword-before-0.38-out-of-bounds-read-via-vget6stylesheet-and-vget8stylesheet) (`third-party-advisory`)

## Affected packages

- `antiword` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+antiword+in%3Atitle))
  - 0.37-unstable-2026-06-03@master
  - 0.37@release-26.05
  - 0.37-unstable-2026-06-03@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603678
