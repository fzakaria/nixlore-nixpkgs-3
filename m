From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ouch through 0.8.3 Mark-of-the-Web Bypass via Archive Extraction
Date: Sat, 02 Jan 2027 13:54:23 +0000
Message-ID: <610619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610619
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0061)

## [CVE-2026-163779](https://tracker.security.nixos.org/suggestions/by-id/104359) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163779))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Ouch through 0.8.3 Mark-of-the-Web Bypass via Archive Extraction**
Ouch through 0.8.3 on Windows contains a protection mechanism failure that allows attackers to bypass Mark-of-the-Web by omitting Zone.Identifier streams on extracted files. Attackers can deliver executables, scripts or Office documents inside downloaded zip, tar, 7z or rar archives that open without SmartScreen, security warnings or Protected View.

### References

- [ouch 0.8.3 Release Notes](https://github.com/ouch-org/ouch/releases/tag/0.8.3) (`release-notes`, `product`)
- [VulnCheck Advisory: Ouch through 0.8.3 Mark-of-the-Web Bypass via Archive Extraction](https://www.vulncheck.com/advisories/CVE-2026-163779) (`third-party-advisory`)
- https://github.com/ouch-org/ouch/blob/0.8.3/src/archive/zip.rs#L100-L115 (`technical-description`)
- https://github.com/EnisAksu/Argonis/blob/main/CVEs/ouch/ouch_MoTW_Bypass.md (`exploit`, `technical-description`)

## Affected packages

- `ouch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ouch+in%3Atitle))
  - 0.8.3@master
  - 0.8.3@release-26.11
- `ouch-rar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ouch-rar+in%3Atitle))
  - 0.8.3@master
  - 0.8.3@release-26.11

## Affected package maintainers

@krovuxdev, @psibi, @philocalyst

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610619
