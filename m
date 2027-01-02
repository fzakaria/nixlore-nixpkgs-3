From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Double Commander before 1.2.13 Mark-of-the-Web Bypass via Archive Extraction
Date: Sat, 02 Jan 2027 13:54:45 +0000
Message-ID: <610622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610622
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0064)

## [CVE-2026-163784](https://tracker.security.nixos.org/suggestions/by-id/104386) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163784))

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

**Double Commander before 1.2.13 Mark-of-the-Web Bypass via Archive Extraction**
Double Commander before 1.2.13 on Windows contains a protection mechanism failure that drops the Zone.Identifier stream when TWcxArchiveCopyOutOperation.MainExecute() extracts archive entries. Attackers can deliver executables, scripts or Office documents inside downloaded archives that open without SmartScreen, Open File warnings or Office Protected View.

### References

- [VulnCheck Advisory: Double Commander before 1.2.13 Mark-of-the-Web Bypass via Archive Extraction](https://www.vulncheck.com/advisories/CVE-2026-163784) (`third-party-advisory`)
- [doublecmd v1.2.13 Release Notes](https://github.com/doublecmd/doublecmd/releases/tag/v1.2.13) (`release-notes`)
- https://github.com/doublecmd/doublecmd/commit/5fdd7d62ff66523617db19b27e1fbf458159d0da (`patch`)
- https://github.com/doublecmd/doublecmd/commit/afa43cdb3f512038502c6c7a4fa48dc4276da5bb (`patch`)
- https://github.com/EnisAksu/Argonis/blob/main/CVEs/DoubleCommander/DoubleCommander_MoTW_Bypass.md (`technical-description`, `exploit`)
- https://github.com/doublecmd/doublecmd/blob/v1.2.12/src/filesources/wcxarchive/uwcxarchivecopyoutoperation.pas#L265-L360 (`technical-description`)

## Affected packages

- `doublecmd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+doublecmd+in%3Atitle))
  - 1.2.12@master
  - 1.2.11@release-26.11

## Affected package maintainers

@Gordon01

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610622
