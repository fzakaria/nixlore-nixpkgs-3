From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wallabag before 2.6.18 and 2.7.0-alpha.2 Local File Read and SSRF via EPUB Export
Date: Wed, 23 Dec 2026 14:47:39 +0000
Message-ID: <606482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606482
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4131)

## [CVE-2026-156965](https://tracker.security.nixos.org/suggestions/by-id/98497) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156965))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**Wallabag before 2.6.18 and 2.7.0-alpha.2 Local File Read and SSRF via EPUB Export**
Wallabag before 2.6.18 and 2.7.0-alpha.2 contains an externally controlled reference vulnerability in EntriesExport::produceEpub() that allows authenticated users to read local files and perform server-side request forgery. Attackers can embed link href or img src references in entry content so PHPePub embeds application secrets or the database into exported EPUBs, or queries internal hosts.

### References

- [wallabag 2.6.18 Release Notes](https://github.com/wallabag/wallabag/releases/tag/2.6.18) (`release-notes`)
- [GitHub Security Advisory (GHSA-gr83-54pj-xch4)](https://github.com/wallabag/wallabag/security/advisories/GHSA-gr83-54pj-xch4) (`vendor-advisory`)
- https://github.com/wallabag/wallabag/commit/a349f0447be51285d2ddbf14d5c76e6eb1f67b36 (`patch`)
- https://github.com/wallabag/wallabag/blob/2.6.17/src/Wallabag/CoreBundle/Helper/EntriesExport.php#L188-L229 (`technical-description`)
- [VulnCheck Advisory: Wallabag before 2.6.18 and 2.7.0-alpha.2 Local File Read and SSRF via EPUB Export](https://www.vulncheck.com/advisories/wallabag-before-2.6.18-and-2.7.0-alpha.2-local-file-read-and-ssrf-via-epub-export) (`third-party-advisory`)

## Affected packages

- `wallabag` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wallabag+in%3Atitle))
  - 2.6.14@master
  - 2.6.14@release-26.05
  - 2.6.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606482
