From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SQLite through 3.55.0 Heap Buffer Overflow via FTS5 NEAR Query
Date: Fri, 18 Dec 2026 16:39:15 +0000
Message-ID: <604299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604299
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4085)

## [CVE-2026-154739](https://tracker.security.nixos.org/suggestions/by-id/96104) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154739))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**SQLite through 3.55.0 Heap Buffer Overflow via FTS5 NEAR Query**
SQLite through 3.55.0 built with FTS5 contains a heap buffer overflow vulnerability that allows attackers able to execute SQL to corrupt heap memory via FTS5 tables with pgsz=65536. Attackers can issue a NEAR query whose truncated position list is rewritten past the buffer end in fts5ExprNearIsMatch(), potentially achieving code execution in the host process.

### References

- https://sqlite.org/src/info/bbbd431a20 (`patch`)
- https://sqlite.org/bugs/forumpost/9c774e7435 (`issue-tracking`)
- https://github.com/sqlite/sqlite/commit/2f98790dd224128726c92a5771334d50fbab5f3a (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_expr.c#L933-L937 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_config.c#L937-L941 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_index.c#L4515-L4524 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Heap Buffer Overflow via FTS5 NEAR Query](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-heap-buffer-overflow-via-fts5-near-query) (`third-party-advisory`)

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604299
