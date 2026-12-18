From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SQLite through 3.55.0 Heap Buffer Over-Read via FTS5 fts5FlushOneHash()
Date: Fri, 18 Dec 2026 16:39:13 +0000
Message-ID: <604298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604298
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4084)

## [CVE-2026-154742](https://tracker.security.nixos.org/suggestions/by-id/96254) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154742))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**SQLite through 3.55.0 Heap Buffer Over-Read via FTS5 fts5FlushOneHash()**
SQLite through 3.55.0 built with FTS5 contains a heap buffer over-read in fts5FlushOneHash() when secure-delete is enabled, caused by fts5SegIterNext() not clearing the bDelete flag during fts5vocab scans. Attackers able to execute SQL statements can rewrite the same rowid within a transaction and read the resulting %_data blocks to disclose heap memory, including pointers, and corrupt the FTS5 index.

### References

- https://sqlite.org/src/info/89c3edfb3a (`patch`)
- https://sqlite.org/bugs/forumpost/ea229da1bf (`issue-tracking`, `exploit`)
- https://github.com/sqlite/sqlite/commit/2e21a28e8d6f579abceae3e995797a866e83356e (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_index.c#L2296-L2303 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_index.c#L6014-L6030 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Heap Buffer Over-Read via FTS5 fts5FlushOneHash()](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-heap-buffer-over-read-via-fts5-fts5flushonehash) (`third-party-advisory`)

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604298
