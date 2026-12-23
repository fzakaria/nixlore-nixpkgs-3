From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet through 5.0.1 CSV Formula Injection via Report Export Results
Date: Wed, 23 Dec 2026 11:16:24 +0000
Message-ID: <606357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606357
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4087)

## [CVE-2026-156323](https://tracker.security.nixos.org/suggestions/by-id/97864) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156323))

**2.1 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:P/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Fleet through 5.0.1 CSV Formula Injection via Report Export Results**
Fleet through 5.0.1 contains a CSV formula injection vulnerability in report export because formatFieldForCSV does not neutralize leading =, +, - or @ characters. Attackers controlling an enrolled host can return scheduled query results beginning with spreadsheet formulas, which execute when operators open exported CSV files.

### References

- https://github.com/fleetdm/fleet/pull/59764 (`patch`, `issue-tracking`)
- https://github.com/fleetdm/fleet/commit/7eea58544f515605b28b57a43c0a145a26cc62a3 (`patch`)
- https://github.com/fleetdm/fleet/blob/fleet-v5.0.1/frontend/utilities/convert_to_csv/index.ts#L10-L29 (`technical-description`)
- [VulnCheck Advisory: Fleet through 5.0.1 CSV Formula Injection via Report Export Results](https://www.vulncheck.com/advisories/fleet-through-5.0.1-csv-formula-injection-via-report-export-results) (`third-party-advisory`)

## Affected packages

- `fleet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fleet+in%3Atitle))
  - 4.92.1@master
  - 4.92.1@release-26.05
  - 4.92.1@release-26.11

## Affected package maintainers

@asauzeau, @bddvlpr, @LeSuisse

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606357
