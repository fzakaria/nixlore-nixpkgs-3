From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deeplook svglib before 2.5.0 Code Injection via EPS in data:image/png URIs
Date: Sat, 02 Jan 2027 13:45:36 +0000
Message-ID: <610585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610585
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0028)

## [CVE-2026-162438](https://tracker.security.nixos.org/suggestions/by-id/103564) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162438))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Deeplook svglib before 2.5.0 Code Injection via EPS in data:image/png URIs**
Deeplook svglib before 2.5.0 contains a code injection vulnerability in xlink_href_target() that allows attackers to trigger Ghostscript execution by embedding EPS data in base64 data:image/png image hrefs. Attackers can supply SVG files converted with svg2rlg() to run PostScript programs that exhaust CPU or memory, write sandbox-permitted files, and leak interpreter details.

### References

- [svglib v2.5.0 Release Notes](https://github.com/deeplook/svglib/releases/tag/v2.5.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-h5r7-mh88-vjm4)](https://github.com/deeplook/svglib/security/advisories/GHSA-h5r7-mh88-vjm4) (`vendor-advisory`)
- https://github.com/deeplook/svglib/blob/v2.4.0/src/svglib/svglib.py#L1818-L1826 (`technical-description`)
- https://github.com/deeplook/svglib/commit/5e92585a1e78324272121f0985ec0347e7061cc6 (`patch`)
- [VulnCheck Advisory: Deeplook svglib before 2.5.0 Code Injection via EPS in data:image/png URIs](https://www.vulncheck.com/advisories/deeplook-svglib-before-2.5.0-code-injection-via-eps-in-data-image-png-uris) (`third-party-advisory`)

## Affected packages

- `python313Packages.svglib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.svglib+in%3Atitle))
  - 2.2.0@release-26.11
- `python314Packages.svglib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.svglib+in%3Atitle))
  - 2.2.0@master
  - 2.2.0@release-26.11
- `python315Packages.svglib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python315Packages.svglib+in%3Atitle))
  - 2.2.0@master

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610585
