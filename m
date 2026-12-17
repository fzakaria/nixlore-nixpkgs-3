From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Phonopy through 4.14.0 Insecure Deserialization via YAML Loader
Date: Thu, 17 Dec 2026 12:34:51 +0000
Message-ID: <603693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603693
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4019)

## [CVE-2026-151930](https://tracker.security.nixos.org/suggestions/by-id/93604) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151930))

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

**Phonopy through 4.14.0 Insecure Deserialization via YAML Loader**
Phonopy through 4.14.0 contains an insecure deserialization vulnerability in load_yaml() and related YAML readers that use PyYAML's unsafe yaml.Loader or CLoader. Attackers can supply crafted phonopy.yaml, band.yaml, mesh.yaml or thermal_properties.yaml files with !!python/object tags to execute Python code when loaded via phonopy.load() or command-line tools.

### References

- https://github.com/phonopy/phonopy/issues/1122 (`issue-tracking`)
- https://github.com/phonopy/phonopy/blob/v4.14.0/phonopy/file_IO.py#L20-L23 (`technical-description`)
- https://github.com/phonopy/phonopy/commit/7f4a219e8bb538f74a720a5c2baed2bee6615ad9 (`patch`)
- https://github.com/phonopy/phonopy/blob/v4.14.0/phonopy/interface/phonopy_yaml.py#L1206-L1222 (`technical-description`)
- [VulnCheck Advisory: Phonopy through 4.14.0 Insecure Deserialization via YAML Loader](https://www.vulncheck.com/advisories/phonopy-through-4.14.0-insecure-deserialization-via-yaml-loader) (`third-party-advisory`)

## Affected packages

- `python313Packages.phonopy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.phonopy+in%3Atitle))
  - 4.7.2@master
  - 3.5.1@release-26.05
  - 4.7.2@release-26.11
- `python314Packages.phonopy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.phonopy+in%3Atitle))
  - 4.7.2@master
  - 3.5.1@release-26.05
  - 4.7.2@release-26.11

## Affected package maintainers

@PsyanticY, @CHN-beta

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603693
