From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite: security issues =< 3.55.0
Date: Sat, 02 Jan 2027 13:34:59 +0000
Message-ID: <610567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610567
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0013)

## [CVE-2026-162442](https://tracker.security.nixos.org/suggestions/by-id/103218) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162442))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**SQLite 3.55.0 Stack Exhaustion via Nested Generated Column Expressions**
SQLite 3.55.0 contains an uncontrolled recursion vulnerability in sqlite3ExprCodeGeneratedColumn() in src/expr.c that allows attackers to exhaust the stack by bypassing expression depth limits. Attackers can supply a database file or SQL defining chained VIRTUAL generated columns wrapping deeply nested function calls to crash the host process.

### References

- https://sqlite.org/src/info/a920708e936e798a (`patch`)
- https://sqlite.org/bugs/forumpost/2026-12-29T19:00:38Z (`exploit`, `issue-tracking`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/src/expr.c#L4796-L4811 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/318e80e8f8a1c16476597e17ad268405f91e638c (`patch`)
- [VulnCheck Advisory: SQLite 3.55.0 Stack Exhaustion via Nested Generated Column Expressions](https://www.vulncheck.com/advisories/sqlite-3.55.0-stack-exhaustion-via-nested-generated-column-expressions) (`third-party-advisory`)

## [CVE-2026-162307](https://tracker.security.nixos.org/suggestions/by-id/103223) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162307))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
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

**SQLite through 3.55.0 Heap Buffer Overflow via FTS3/FTS4 fts3TruncateNode()**
SQLite through 3.55.0 built with FTS3 or FTS4 contains a heap-based buffer overflow vulnerability in fts3TruncateNode() that allows attackers to write past an allocation during incremental merges. Attackers can supply a crafted database whose FTS4 segment directory returns a truncated root node, triggering an out-of-bounds write during a merge that corrupts heap memory or crashes the process.

### References

- https://sqlite.org/src/info/36e9fb5730 (`patch`)
- https://sqlite.org/bugs/forumpost/e8d8384b1d (`issue-tracking`)
- https://sqlite.org/bugs/info/c0666aaa548575c5 (`exploit`, `issue-tracking`)
- https://github.com/sqlite/sqlite/commit/2845f9e77b8bbea9927bc3aca028824df69145ac (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts3/fts3_write.c#L3868-L3880 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts3/fts3_write.c#L4667-L4706 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts3/fts3_write.c#L4745-L4751 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Heap Buffer Overflow via FTS3/FTS4 fts3TruncateNode()](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-heap-buffer-overflow-via-fts3-fts4-fts3truncatenode) (`third-party-advisory`)

## [CVE-2026-162306](https://tracker.security.nixos.org/suggestions/by-id/103303) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162306))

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

**SQLite through 3.55.0 Use-After-Free via fts5vocab fts5VocabOpenMethod()**
SQLite through 3.55.0 built with FTS5 contains a use-after-free vulnerability in fts5VocabOpenMethod() that resolves cursor ids from a MATCH query to unrelated FTS5 cursors. Attackers executing SQL including DDL can bind an fts5vocab table to an unrelated FTS5 table via a view, then trigger a schema rollback so fts5VocabResetCursor() reads freed memory and crashes.

### References

- https://sqlite.org/src/info/3a2b8b0a09 (`patch`)
- https://sqlite.org/bugs/forumpost/883b023382 (`issue-tracking`)
- https://sqlite.org/bugs/info/d590d63704b95bc9 (`issue-tracking`)
- https://github.com/sqlite/sqlite/commit/932afe8238c0ff7c665c6ec16d75119a6b361a18 (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_vocab.c#L395-L399 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_main.c#L1180-L1182 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Use-After-Free via fts5vocab fts5VocabOpenMethod()](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-use-after-free-via-fts5vocab-fts5vocabopenmethod) (`third-party-advisory`)

## [CVE-2026-162672](https://tracker.security.nixos.org/suggestions/by-id/103521) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162672))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**SQLite through 3.55.0 Defensive Mode Bypass via Trigger Writes to Shadow Tables**
SQLite through 3.55.0 contains a protection mechanism failure in tabIsReadOnly() that allows attackers to bypass SQLITE_DBCONFIG_DEFENSIVE by writing to virtual table shadow tables through triggers. Attackers able to create tables, triggers and enable foreign keys can fire a trigger from a virtual table's foreign key cascade to overwrite FTS4, FTS5 or R-Tree shadow table contents.

### References

- https://sqlite.org/bugs/forumpost/ef72949a5d (`exploit`, `issue-tracking`)
- https://sqlite.org/src/info/072c06af7c7b17bb5 (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/src/delete.c#L98-L110 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/src/build.c#L3592-L3603 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/d2708a67f8a10270ad563b2f21933a4caf580bcb (`patch`)
- [VulnCheck Advisory: SQLite through 3.55.0 Defensive Mode Bypass via Trigger Writes to Shadow Tables](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-defensive-mode-bypass-via-trigger-writes-to-shadow-tables) (`third-party-advisory`)

## [CVE-2026-162312](https://tracker.security.nixos.org/suggestions/by-id/103554) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162312))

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

**SQLite through 3.55.0 Heap Buffer Over-Read via jsonEachColumn() Root Path**
SQLite through 3.55.0 contains a heap buffer over-read vulnerability in the json_each, json_tree, jsonb_each and jsonb_tree table-valued functions that allows attackers to read heap memory via an unchecked allocation failure in jsonEachFilter(). Attackers who can execute SQL can lower PRAGMA hard_heap_limit while a long root path is copied, then read the root column to disclose process memory such as connection pointers.

### References

- https://sqlite.org/bugs/forumpost/09469858b6 (`issue-tracking`)
- https://sqlite.org/bugs/forumpost/d42110dda6 (`issue-tracking`)
- https://sqlite.org/src/info/338ac7843fa075d3d (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/src/json.c#L5472-L5474 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/src/json.c#L5741-L5743 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/src/json.c#L5877-L5910 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/7d7f091ddeed8278646a999fd3c3e97cd189031a (`patch`)
- [VulnCheck Advisory: SQLite through 3.55.0 Heap Buffer Over-Read via jsonEachColumn() Root Path](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-heap-buffer-over-read-via-jsoneachcolumn-root-path) (`third-party-advisory`)

## [CVE-2026-162305](https://tracker.security.nixos.org/suggestions/by-id/103557) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162305))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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

**SQLite through 3.55.0 Out-of-Bounds Read via R-Tree rtreeUpdate()**
SQLite through 3.55.0 built with the R-Tree extension contains an out-of-bounds read vulnerability in rtreeUpdate() that allows attackers to read past the xUpdate argument array by hiding auxiliary columns. Attackers can use comments and newlines in CREATE VIRTUAL TABLE rtree statements or supply crafted databases to pass attacker-influenced pointers to sqlite3_bind_value(), crashing the process or reading unrelated memory.

### References

- https://sqlite.org/bugs/forumpost/bc41ea8bd3 (`issue-tracking`)
- https://sqlite.org/src/info/d85cc64f4e5de60c (`patch`)
- https://sqlite.org/bugs/info/cb9ffe6b730b0816 (`issue-tracking`)
- https://github.com/sqlite/sqlite/commit/ed87e3c0f2c4b880f4fdfdcef80a1e073b90d051 (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/rtree/rtree.c#L3322-L3328 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/rtree/rtree.c#L3770-L3785 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Out-of-Bounds Read via R-Tree rtreeUpdate()](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-out-of-bounds-read-via-r-tree-rtreeupdate) (`third-party-advisory`)

## Affected packages

- `sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sqlite+in%3Atitle))
  - 3.54.1@master
  - 3.54.1@release-26.11

## Affected package maintainers

@andir, @balsoft, @np, @pyrox0

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610567
