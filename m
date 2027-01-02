From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.rdoc: security issues < 8.2.0
Date: Sat, 02 Jan 2027 12:22:40 +0000
Message-ID: <610527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610527
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0005)

## [CVE-2026-163762](https://tracker.security.nixos.org/suggestions/by-id/104406) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163762))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**RDoc 8.0.0 before 8.2.0 Information Disclosure via Missing Host Header Validation**
RDoc 8.0.0 before 8.2.0 contains an origin validation error in RDoc::Server#handle_client that allows remote attackers to read served documentation by ignoring Host headers. Attackers can lure a developer running rdoc --server to a malicious page and use DNS rebinding or script-tag loading of /js/search_data.js to read method source, names, paths and comments.

### References

- [rdoc v8.2.0 Release Notes](https://github.com/ruby/rdoc/releases/tag/v8.2.0) (`release-notes`)
- [VulnCheck Advisory: RDoc 8.0.0 before 8.2.0 Information Disclosure via Missing Host Header Validation](https://www.vulncheck.com/advisories/CVE-2026-163762) (`third-party-advisory`)
- [GitHub Security Advisory (GHSA-f2h7-gh53-jh39)](https://github.com/ruby/rdoc/security/advisories/GHSA-f2h7-gh53-jh39) (`vendor-advisory`)
- https://github.com/ruby/rdoc/blob/v8.1.0/lib/rdoc/server.rb#L178-L180 (`technical-description`)
- https://github.com/ruby/rdoc/commit/ebfb6aa4715632f52897763e4c57bfb9324f9263 (`patch`)

## [CVE-2026-163743](https://tracker.security.nixos.org/suggestions/by-id/104437) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163743))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**RDoc 4.0.0 before 8.2.0 Path Traversal via RDoc::RI::Servlet#asset on Windows**
RDoc 4.0.0 before 8.2.0 contains a path traversal vulnerability in RDoc::RI::Servlet#asset that allows unauthenticated remote attackers to read files by using backslash traversal segments. Attackers reaching a ri --server or gem server instance on Windows can request asset paths containing ..\ segments to read any file on the same drive readable by the server user.

### References

- [rdoc v8.2.0 Release Notes](https://github.com/ruby/rdoc/releases/tag/v8.2.0) (`release-notes`)
- [VulnCheck Advisory: RDoc 4.0.0 before 8.2.0 Path Traversal via RDoc::RI::Servlet#asset on Windows](https://www.vulncheck.com/advisories/CVE-2026-163743) (`third-party-advisory`)
- https://github.com/ruby/rdoc/blob/v8.1.0/lib/rdoc/ri/driver.rb#L1529 (`technical-description`)
- [GitHub Security Advisory (GHSA-r7hm-9qmr-qfh4)](https://github.com/ruby/rdoc/security/advisories/GHSA-r7hm-9qmr-qfh4) (`vendor-advisory`)
- https://github.com/ruby/rdoc/blob/v8.1.0/lib/rdoc/ri/servlet.rb#L102-L109 (`technical-description`)
- https://github.com/ruby/rdoc/commit/2d2163bb24d8e3f52050b28610b6b6fab748de3f (`patch`)

## Affected packages

- `rubyPackages.rdoc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.rdoc+in%3Atitle))
  - 6.15.1@master
  - 6.15.1@release-26.11
- `rubyPackages_3_4.rdoc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.rdoc+in%3Atitle))
  - 6.15.1@master
  - 6.15.1@release-26.11
- `rubyPackages_4_0.rdoc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.rdoc+in%3Atitle))
  - 6.15.1@master
  - 6.15.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610527
