From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SQLite through 3.55.0 Use-After-Free via FTS5 Auxiliary Function
Date: Thu, 17 Dec 2026 12:36:25 +0000
Message-ID: <603714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603714
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4039)

## [CVE-2026-152923](https://tracker.security.nixos.org/suggestions/by-id/94111) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152923))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**SQLite through 3.55.0 Use-After-Free via FTS5 Auxiliary Function**
SQLite through 3.55.0 contains a use-after-free vulnerability in the FTS5 extension that allows attackers able to execute SQL statements to read freed heap memory via exhausted ORDER BY rank cursors. Attackers can call an auxiliary function such as highlight() with a column value equal to the exhausted cursor's ID, walking a stale position list to disclose heap contents or crash the process.

### References

- https://sqlite.org/src/info/c4b3ee0d69 (`patch`)
- https://sqlite.org/bugs/forumpost/85a5ac063a (`issue-tracking`)
- https://github.com/sqlite/sqlite/commit/3504ed01978e059f6cdc1610d91e6ce77b59cd2b (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_main.c#L898-L906 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_main.c#L2983-L3005 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Use-After-Free via FTS5 Auxiliary Function](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-use-after-free-via-fts5-auxiliary-function) (`third-party-advisory`)

## Affected packages

- `sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sqlite+in%3Atitle))
  - 3.54.1@master
  - 3.53.3@release-26.05
  - 3.54.1@release-26.11

## Affected package maintainers

@balsoft, @andir, @pyrox0, @np

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603714
