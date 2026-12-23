From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite: security issues < 3.55.0
Date: Wed, 23 Dec 2026 14:13:06 +0000
Message-ID: <606425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606425
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4091)

## [CVE-2026-156332](https://tracker.security.nixos.org/suggestions/by-id/97787) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156332))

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

**SQLite 3.52.0 before 3.55.0 Heap Buffer Overflow via qrfEscape() Integer Overflow**
SQLite 3.52.0 before 3.55.0 contains an integer overflow in qrfEscape() in ext/qrf/qrf.c that causes a heap buffer overflow in the sqlite3 command-line shell. In builds with an enlarged SQLITE_MAX_LENGTH, attackers can supply values with over a billion control characters to overwrite heap memory and crash the shell during -escape symbol output.

### References

- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/600d2afed6 (`issue-tracking`)
- https://sqlite.org/src/info/3e6a95842ea14ca5 (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/qrf/qrf.c#L774-L830 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/e3e7f05ae4eac4816620bdfd405690b9731b6fc1 (`patch`)
- [VulnCheck Advisory: SQLite 3.52.0 before 3.55.0 Heap Buffer Overflow via qrfEscape() Integer Overflow](https://www.vulncheck.com/advisories/sqlite-3.52.0-before-3.55.0-heap-buffer-overflow-via-qrfescape-integer-overflow) (`third-party-advisory`)

## [CVE-2026-156334](https://tracker.security.nixos.org/suggestions/by-id/97796) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156334))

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

**SQLite before 3.55.0 Divide by Zero in FTS3 fts3EvalAverageDocsize()**
SQLite before 3.55.0 with FTS3 or FTS4 enabled contains a divide by zero vulnerability in fts3EvalAverageDocsize() that allows attackers to crash the process via crafted %_stat values. Attackers can supply a crafted FTS4 database with a negative document count to trigger a fatal integer division fault during MATCH query deferred phrase evaluation.

### References

- https://sqlite.org/src/info/0890bfc77a (`patch`)
- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/d252a8316a (`issue-tracking`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/fts3/fts3.c#L5013-L5058 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/d0c118d9235e3facb483eb0919665fa5a867660b (`patch`)
- [VulnCheck Advisory: SQLite before 3.55.0 Divide by Zero in FTS3 fts3EvalAverageDocsize()](https://www.vulncheck.com/advisories/sqlite-before-3.55.0-divide-by-zero-in-fts3-fts3evalaveragedocsize) (`third-party-advisory`)

## [CVE-2026-156329](https://tracker.security.nixos.org/suggestions/by-id/97822) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156329))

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

**SQLite 3.35.0 before 3.55.0 Stack Exhaustion via VACUUM execSql() Recursion**
SQLite 3.35.0 before 3.55.0 contains an uncontrolled recursion vulnerability in execSql() in src/vacuum.c that runs returned CRE or INS rows without verifying a SELECT. Attackers can supply a crafted database whose sqlite_schema holds a self-returning INSERT ... SELECT ... RETURNING statement, causing stack overflow and crash when VACUUM runs.

### References

- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/dc362e6e71 (`issue-tracking`)
- https://sqlite.org/src/info/eca6785f35034acd (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/src/vacuum.c#L32-L61 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/7379e9243411a79b413267cb2420cdf38b49743e (`patch`)
- [VulnCheck Advisory: SQLite 3.35.0 before 3.55.0 Stack Exhaustion via VACUUM execSql() Recursion](https://www.vulncheck.com/advisories/sqlite-3.35.0-before-3.55.0-stack-exhaustion-via-vacuum-execsql-recursion) (`third-party-advisory`)

## [CVE-2026-156335](https://tracker.security.nixos.org/suggestions/by-id/97866) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156335))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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

**SQLite before 3.55.0 Heap Buffer Over-Read in sqlite3Insert()**
SQLite before 3.55.0 built with SQLITE_ENABLE_HIDDEN_COLUMNS contains a heap buffer over-read in sqlite3Insert() caused by miscalculating the INTEGER PRIMARY KEY position. Attackers able to execute SQL can create tables with hidden columns preceding an INTEGER PRIMARY KEY and insert without a column list to read heap memory, corrupt rowids, or crash applications.

### References

- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/8c41d47ab9 (`issue-tracking`)
- https://sqlite.org/src/info/0f62467761be5d8d (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/src/insert.c#L1215-L1230 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/c490851f1c38d0366870d0e1befbdf1028219f8b (`patch`)
- [VulnCheck Advisory: SQLite before 3.55.0 Heap Buffer Over-Read in sqlite3Insert()](https://www.vulncheck.com/advisories/sqlite-before-3.55.0-heap-buffer-over-read-in-sqlite3insert) (`third-party-advisory`)

## [CVE-2026-156333](https://tracker.security.nixos.org/suggestions/by-id/97938) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156333))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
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
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**SQLite before 3.55.0 Memory Leak in FTS3 fts3EvalDeferredPhrase()**
SQLite before 3.55.0 with FTS3 or FTS4 enabled contains a memory leak in fts3EvalDeferredPhrase() in ext/fts3/fts3.c that fails to free the aPoslist position list on error. Attackers able to run full-text queries against a crafted FTS4 index under a restricted heap limit can trigger sqlite3Fts3DeferredTokenList() failures to leak memory on each failed query.

### References

- https://sqlite.org/src/info/05f0ce6ccc (`patch`)
- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/30a43017d5 (`issue-tracking`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/fts3/fts3.c#L4383-L4400 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/d60b63001e728dc68e255384c82e0e90c6ae0718 (`patch`)
- [VulnCheck Advisory: SQLite before 3.55.0 Memory Leak in FTS3 fts3EvalDeferredPhrase()](https://www.vulncheck.com/advisories/sqlite-before-3.55.0-memory-leak-in-fts3-fts3evaldeferredphrase) (`third-party-advisory`)

## [CVE-2026-156328](https://tracker.security.nixos.org/suggestions/by-id/97945) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156328))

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

**SQLite before 3.55.0 Stack Exhaustion via R-Tree removeNode() Recursion**
SQLite before 3.55.0 with the R-Tree extension contains an uncontrolled recursion vulnerability in removeNode() and deleteCell() because fixLeafParent() does not bound parent chain length. Attackers can supply a crafted database whose %_parent shadow table chains thousands of nodes back to the root, causing stack overflow crashes when R-Tree rows are deleted.

### References

- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/3b6b5163a0 (`issue-tracking`)
- https://sqlite.org/src/info/b6edb25b374b1464 (`patch`)
- https://github.com/sqlite/sqlite/commit/7bc8f5b4229500618e568e3e1f83b4c9ef9113ab (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/rtree/rtree.c#L2749-L2780 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/rtree/rtree.c#L2784-L2832 (`technical-description`)
- [VulnCheck Advisory: SQLite before 3.55.0 Stack Exhaustion via R-Tree removeNode() Recursion](https://www.vulncheck.com/advisories/sqlite-before-3.55.0-stack-exhaustion-via-r-tree-removenode-recursion) (`third-party-advisory`)

## [CVE-2026-156330](https://tracker.security.nixos.org/suggestions/by-id/97979) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156330))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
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
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**SQLite before 3.55.0 Memory Leak via FTS5 sqlite3Fts5ExprAnd()**
SQLite before 3.55.0 with FTS5 enabled contains a memory leak in sqlite3Fts5ExprAnd() that fails to free the parser error message when combining two MATCH expressions fails. Attackers able to execute SQL can repeatedly submit rejected full-text queries, such as deeply chained NOT operators, to leak memory and increase host process memory use.

### References

- https://sqlite.org/src/info/c91d44a869 (`patch`)
- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/4f8a7564af (`issue-tracking`)
- https://github.com/sqlite/sqlite/commit/8e878f8774f0280a7eb62c50f87d904c8896daf2 (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/fts5/fts5_expr.c#L457-L491 (`technical-description`)
- [VulnCheck Advisory: SQLite before 3.55.0 Memory Leak via FTS5 sqlite3Fts5ExprAnd()](https://www.vulncheck.com/advisories/sqlite-before-3.55.0-memory-leak-via-fts5-sqlite3fts5exprand) (`third-party-advisory`)

## [CVE-2026-156327](https://tracker.security.nixos.org/suggestions/by-id/98005) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156327))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**SQLite before 3.55.0 NULL Pointer Dereference via SHA1 Extension sha1_query()**
SQLite before 3.55.0 contains a NULL pointer dereference vulnerability in the sha1_query() function of the SHA1 extension that passes a stale blob length with a NULL pointer to hash_step(). Attackers able to execute SQL can set a low PRAGMA hard_heap_limit and hash a large zeroblob to trigger an invalid read and crash the host process.

### References

- https://sqlite.org/src/info/bd9d4b843f (`patch`)
- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/c818462d7e (`issue-tracking`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/ext/misc/sha1.c#L393-L398 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/5264ae4cb8801292772bdb08851aa5f66260931b (`patch`)
- [VulnCheck Advisory: SQLite before 3.55.0 NULL Pointer Dereference via SHA1 Extension sha1_query()](https://www.vulncheck.com/advisories/sqlite-before-3.55.0-null-pointer-dereference-via-sha1-extension-sha1-query) (`third-party-advisory`)

## [CVE-2026-156331](https://tracker.security.nixos.org/suggestions/by-id/97781) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156331))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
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
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**SQLite 3.53.7 before 3.55.0 Memory Leak in sqlite3WhereRightJoinLoop() via RIGHT JOIN Limit**
SQLite 3.53.7 before 3.55.0 contains a memory leak in sqlite3WhereRightJoinLoop() that fails to free duplicated WHERE expressions when the nested RIGHT JOIN limit is exceeded. Attackers able to execute SQL can repeatedly submit queries with 100 or more nested RIGHT JOINs to leak memory and increase host process memory use.

### References

- https://sqlite.org/releaselog/3_55_0.html (`release-notes`)
- https://sqlite.org/bugs/forumpost/dfd26071e5 (`issue-tracking`)
- https://sqlite.org/src/info/2dc38f64c1a4967a (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.54.1/src/wherecode.c#L2940-L2976 (`technical-description`)
- https://github.com/sqlite/sqlite/commit/5fcc3da9d353f49c8e1a4c59b2b4c8aa8587b57d (`patch`)
- [VulnCheck Advisory: SQLite 3.53.7 before 3.55.0 Memory Leak in sqlite3WhereRightJoinLoop() via RIGHT JOIN Limit](https://www.vulncheck.com/advisories/sqlite-3.53.7-before-3.55.0-memory-leak-in-sqlite3whererightjoinloop-via-right-join-limit) (`third-party-advisory`)

## Affected packages

- `sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sqlite+in%3Atitle))
  - 3.54.1@master
  - 3.53.3@release-26.05
  - 3.54.1@release-26.11

## Affected package maintainers

@andir, @balsoft, @np, @pyrox0

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606425
