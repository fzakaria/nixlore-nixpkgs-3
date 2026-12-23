From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Axiomatic Systems Bento4 HEVC Ap4Utils.cpp ReadCache out-of-bounds
Date: Wed, 23 Dec 2026 14:48:49 +0000
Message-ID: <606492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606492
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4141)

## [CVE-2026-156596](https://tracker.security.nixos.org/suggestions/by-id/99630) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156596))

**1.9 LOW** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**Axiomatic Systems Bento4 HEVC Ap4Utils.cpp ReadCache out-of-bounds**
A vulnerability was determined in Axiomatic Systems Bento4 up to 1.6.0-641. The affected element is the function AP4_BitReader::ReadCache of the file Source/C++/Core/Ap4Utils.cpp of the component HEVC Parser. Executing a manipulation can lead to out-of-bounds read. It is possible to launch the attack on the local host. The exploit has been publicly disclosed and may be utilized. This patch is called 1dc8093ef78e1f997b87661661ff9b99d5e6bc45. It is advisable to implement a patch to correct this issue.

### References

- [VDB-462557 | Axiomatic Systems Bento4 HEVC Ap4Utils.cpp ReadCache out-of-bounds](https://vuldb.com/vuln/462557) (`vdb-entry`, `technical-description`)
- [Submit #1143962 | Bento4 up to 1.6.0-641 (commit 9840a9a) Heap-based Buffer Overflow (CWE-122)](https://vuldb.com/submit/1143962) (`third-party-advisory`)
- [VDB-462557 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/462557/cti) (`permissions-required`, `signature`)
- [CVE-2026-156596 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-156596) (`third-party-advisory`)
- https://github.com/axiomatic-systems/Bento4/pull/1073 (`patch`, `issue-tracking`)
- https://github.com/axiomatic-systems/Bento4/issues/1066 (`exploit`, `issue-tracking`)
- https://github.com/axiomatic-systems/Bento4/commit/1dc8093ef78e1f997b87661661ff9b99d5e6bc45 (`patch`)

## Affected packages

- `bento4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bento4+in%3Atitle))
  - 1.6.0-641@master
  - 1.6.0-641@release-26.05
  - 1.6.0-641@release-26.11

## Affected package maintainers

@makefu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606492
