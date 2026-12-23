From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maigret before 0.6.2 Stored XSS via Scanned Profile Data in Reports
Date: Wed, 23 Dec 2026 14:47:37 +0000
Message-ID: <606481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606481
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4130)

## [CVE-2026-156858](https://tracker.security.nixos.org/suggestions/by-id/98536) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156858))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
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

**Maigret before 0.6.2 Stored XSS via Scanned Profile Data in Reports**
Maigret before 0.6.2 contains a stored cross-site scripting vulnerability in generate_report_template() and enrich_link_str() that allows attackers to inject script by planting unescaped markup in profile data. Attackers controlling a scanned profile can embed markup in name, bio, image, or external URL fields that executes when investigators open HTML or PDF reports or the Maigret web UI.

### References

- [maigret v0.6.2 Release Notes](https://github.com/soxoj/maigret/releases/tag/v0.6.2) (`release-notes`)
- https://www.aeon.fun/security/advisories/maigret-report-stored-xss (`third-party-advisory`)
- https://github.com/soxoj/maigret/blob/v0.6.1/maigret/utils.py#L39-L43 (`technical-description`)
- https://github.com/soxoj/maigret/blob/v0.6.1/maigret/report.py#L423-L443 (`technical-description`)
- https://github.com/soxoj/maigret/commit/f2e4f8d3a2db33bd518eb72ff0699726cc8e58bf (`patch`)
- [VulnCheck Advisory: Maigret before 0.6.2 Stored XSS via Scanned Profile Data in Reports](https://www.vulncheck.com/advisories/maigret-before-0.6.2-stored-xss-via-scanned-profile-data-in-reports) (`third-party-advisory`)

## Affected packages

- `maigret` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+maigret+in%3Atitle))
  - 0.6.7@master
  - 0.6.1@release-26.05
  - 0.6.7@release-26.11

## Affected package maintainers

@fabaff, @thtrf

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606481
