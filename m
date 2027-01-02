From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC MP4Box vrml_js.c image_setProperty out-of-bounds write
Date: Sat, 02 Jan 2027 12:20:20 +0000
Message-ID: <610526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610526
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0004)

## [CVE-2026-163794](https://tracker.security.nixos.org/suggestions/by-id/104496) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163794))

**0.9 LOW** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**GPAC MP4Box vrml_js.c image_setProperty out-of-bounds write**
A vulnerability was found in GPAC up to 26.07.0. Affected by this issue is the function image_setProperty of the file src/scenegraph/vrml_js.c of the component MP4Box. The manipulation results in out-of-bounds write. The attack must be initiated from a local position. The exploit has been made public and could be used. The pull request to fix this issue awaits acceptance.

### References

- https://github.com/gpac/gpac/ (`product`)
- [VDB-468415 | GPAC MP4Box vrml_js.c image_setProperty out-of-bounds write](https://vuldb.com/vuln/468415) (`vdb-entry`, `technical-description`)
- [Submit #1174612 | GPAC  GPAC (libgpac QuickJS VRML/X3D scene-scripting bindings; MP4Box and gpac CLIs)  26.08-DEV, master HEAD commit 2eb4054f9c8b23ab4a88f312e50de409cebb8067 (2026-12-16) Heap-based Buffer Overflow (out-of-bounds write) / Memory Corrup](https://vuldb.com/submit/1174612) (`third-party-advisory`)
- [VDB-468415 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/468415/cti) (`permissions-required`, `signature`)
- [CVE-2026-163794 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-163794) (`third-party-advisory`)
- https://github.com/gpac/gpac/pull/4197 (`patch`, `issue-tracking`)
- https://github.com/gpac/gpac/issues/4193 (`issue-tracking`)
- https://github.com/user-attachments/files/36533342/poc.zip (`exploit`, `broken-link`)

## Affected packages

- `gpac` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac+in%3Atitle))
  - 26.07.0@master
  - 26.07.0@release-26.11
- `gpac-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac-unstable+in%3Atitle))
  - 26.07.0-unstable-2026-12-17@master
  - 26.07.0-unstable-2026-12-17@release-26.11

## Affected package maintainers

@thesn10, @mgdelacroix

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610526
