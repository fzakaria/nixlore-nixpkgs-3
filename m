From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matio through 1.6.0 Improper Link Resolution via HDF5 External Links
Date: Sat, 02 Jan 2027 13:48:53 +0000
Message-ID: <610601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610601
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0044)

## [CVE-2026-163488](https://tracker.security.nixos.org/suggestions/by-id/103938) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163488))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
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
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**matio through 1.6.0 Improper Link Resolution via HDF5 External Links**
matio through 1.6.0 contains an improper link resolution vulnerability in the MAT 7.3 (HDF5) reader in src/mat73.c that follows External Links stored as structure fields. Attackers can supply a crafted MAT 7.3 file using External or chained Soft Links to read other local HDF5 datasets or resolve UNC paths on Windows.

### References

- https://github.com/tbeu/matio/blob/v1.6.0/src/mat73.c#L1447-L1462 (`technical-description`)
- https://github.com/tbeu/matio/blob/v1.6.0/src/mat73.c#L3905-L3911 (`technical-description`)
- [GitHub Security Advisory (GHSA-4rh3-qrrp-9758)](https://github.com/tbeu/matio/security/advisories/GHSA-4rh3-qrrp-9758) (`vendor-advisory`)
- https://github.com/tbeu/matio/commit/8462a3a17593b43847976a4be613f647bb2fa74a (`patch`)
- [VulnCheck Advisory: matio through 1.6.0 Improper Link Resolution via HDF5 External Links](https://www.vulncheck.com/advisories/matio-through-1.6.0-improper-link-resolution-via-hdf5-external-links) (`third-party-advisory`)

## Affected packages

- `matio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+matio+in%3Atitle))
  - 1.6.0@master
  - 1.5.30@release-26.11

## Affected package maintainers

@jwillikers

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610601
