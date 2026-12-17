From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbear 2026.90 before 2026.95 Incorrect Permission Assignment via scp sink()
Date: Thu, 17 Dec 2026 12:33:30 +0000
Message-ID: <603683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603683
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4009)

## [CVE-2026-151151](https://tracker.security.nixos.org/suggestions/by-id/93355) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151151))

**7.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**Dropbear 2026.90 before 2026.95 Incorrect Permission Assignment via scp sink()**
Dropbear 2026.90 before 2026.95 contains an incorrect permission assignment vulnerability in the scp client sink() function that allows malicious SCP servers to create setuid or setgid files on clients downloading as root without -p. Attackers controlling the server can supply high mode bits in C or D records that bypass umask masking to plant setuid-root executables, letting local users gain root privileges.

### References

- [dropbear DROPBEAR_2026.95 Release Notes](https://github.com/mkj/dropbear/releases/tag/DROPBEAR_2026.95) (`release-notes`)
- https://github.com/mkj/dropbear/blob/DROPBEAR_2026.94/src/scp.c#L1122-L1125 (`technical-description`)
- https://github.com/mkj/dropbear/blob/DROPBEAR_2026.94/src/scp.c#L1287-L1289 (`technical-description`)
- https://github.com/mkj/dropbear/blob/DROPBEAR_2026.94/src/scp.c#L1367-L1371 (`technical-description`)
- https://github.com/mkj/dropbear/commit/69bc83ff7ba419c1763ba983ef83bba88ea4dc79 (`patch`)
- [VulnCheck Advisory: Dropbear 2026.90 before 2026.95 Incorrect Permission Assignment via scp sink()](https://www.vulncheck.com/advisories/dropbear-2026.90-before-2026.95-incorrect-permission-assignment-via-scp-sink) (`third-party-advisory`)

## Affected packages

- `dropbear` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dropbear+in%3Atitle))
  - 2026.95@master
  - 2026.91@release-26.05
  - 2026.95@release-26.11

## Affected package maintainers

@debtquity

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603683
