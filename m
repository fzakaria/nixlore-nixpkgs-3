From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osxphotos through 0.78.3 Argument Injection via ExifTool File Names
Date: Thu, 17 Dec 2026 12:31:00 +0000
Message-ID: <603668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603668
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3994)

## [CVE-2026-151931](https://tracker.security.nixos.org/suggestions/by-id/92951) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151931))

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

**osxphotos through 0.78.3 Argument Injection via ExifTool File Names**
osxphotos through 0.78.3 contains an argument injection vulnerability in ExifTool.run_commands() that allows attackers to inject exiftool options by appending unescaped file paths to a stay_open argument stream. Attackers can place files with names containing embedded newlines and options like -if with Perl expressions into a photo library to execute commands as the user.

### References

- https://github.com/RhetTbull/osxphotos/issues/2339 (`issue-tracking`)
- https://github.com/RhetTbull/osxphotos/blob/v0.78.3/osxphotos/exiftool.py#L404-L426 (`technical-description`)
- https://github.com/RhetTbull/osxphotos/commit/a26af51168f7fb4c9eba50aeff7673182556536f (`patch`)
- [VulnCheck Advisory: osxphotos through 0.78.3 Argument Injection via ExifTool File Names](https://www.vulncheck.com/advisories/osxphotos-through-0.78.3-argument-injection-via-exiftool-file-names) (`third-party-advisory`)

## Affected packages

- `python313Packages.osxphotos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.osxphotos+in%3Atitle))
  - 0.76.1@master
  - 0.75.1@release-26.05
  - 0.76.1@release-26.11
- `python314Packages.osxphotos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.osxphotos+in%3Atitle))
  - 0.76.1@master
  - 0.75.1@release-26.05
  - 0.76.1@release-26.11

## Affected package maintainers

@Sigmanificient

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603668
