From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgit2: security issues < 1.9.8
Date: Thu, 17 Dec 2026 10:17:07 +0000
Message-ID: <603623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603623
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3984)

## [CVE-2026-154462](https://tracker.security.nixos.org/suggestions/by-id/95272) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154462))

**7.0 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**libgit2 before 1.9.8 Heap Out-of-Bounds Write via Commit-Graph Checksum Parsing**
libgit2 before version 1.9.8 contains a heap out-of-bounds write vulnerability in the commit-graph parser where git_commit_graph_file_parse copies git_oid_size(oid_type) bytes into a fixed 20-byte checksum buffer sized for SHA-1, allowing 12 attacker-controlled bytes to be written past the heap allocation when parsing a SHA-256 repository's commit-graph file. An attacker can craft a malicious repository with a SHA-256 object format declaration and a crafted commit-graph trailer, which triggers the overflow when a victim performs ordinary history-traversal operations like a log view or revision walk, resulting in heap memory corruption with attacker-controlled content.

### References

- [Vendor Patch](https://github.com/libgit2/libgit2/releases/tag/v1.9.8) (`release-notes`, `patch`)
- [Vendor Patch Commit](https://github.com/libgit2/libgit2/commit/4dea018410cae7b16b7d234364341e86c5cf326d) (`patch`)
- [VulnCheck Advisory: libgit2 before 1.9.8 Heap Out-of-Bounds Write via Commit-Graph Checksum Parsing](https://www.vulncheck.com/advisories/libgit2-before-1.9.8-heap-out-of-bounds-write-via-commit-graph-checksum-parsing) (`third-party-advisory`)

## [CVE-2026-154429](https://tracker.security.nixos.org/suggestions/by-id/95652) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154429))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**libgit2 before 1.8.8 and 1.9.8 Symlink Write Outside Working Tree via Merge**
libgit2 before 1.8.8 and 1.9.x before 1.9.8 contains a path traversal vulnerability in merge_diff_detect_df_conflict that misses directory/file conflicts by comparing only adjacent entries. Attackers who get a victim application to merge a crafted branch can have checkout write conflict files through a retained symlink, creating or overwriting files outside the working tree.

### References

- [libgit2 v1.8.8 Release Notes](https://github.com/libgit2/libgit2/releases/tag/v1.8.8) (`release-notes`)
- [libgit2 v1.9.8 Release Notes](https://github.com/libgit2/libgit2/releases/tag/v1.9.8) (`release-notes`)
- https://github.com/libgit2/libgit2/commit/c4618ba48a81170a6c0211caf20e5321d8527c61 (`patch`)
- https://github.com/libgit2/libgit2/commit/de78ecfd93d8e23d46f14baa27ba3d412de6b4b7 (`patch`)
- https://github.com/libgit2/libgit2/blob/49e408b3208bc3093757a1c2db938d3590f3f412/src/libgit2/merge.c#L1656-L1681 (`technical-description`)
- [VulnCheck Advisory: libgit2 before 1.8.8 and 1.9.8 Symlink Write Outside Working Tree via Merge](https://www.vulncheck.com/advisories/libgit2-before-1.8.8-and-1.9.8-symlink-write-outside-working-tree-via-merge) (`third-party-advisory`)

## [CVE-2026-154428](https://tracker.security.nixos.org/suggestions/by-id/95390) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154428))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**libgit2 before 1.8.8 and 1.9.8 Symlink Path Traversal via Checkout Directory Cache**
libgit2 before 1.8.8 and 1.9.0 before 1.9.8 contains a path traversal vulnerability that allows attackers to write files outside the working tree because checkout does not invalidate its mkdir path cache. Attackers can craft a repository that replaces directory a with a symlink A on case-insensitive file systems, causing later checkout or merge writes to overwrite files such as .git/config.

### References

- [libgit2 v1.8.8 Release Notes](https://github.com/libgit2/libgit2/releases/tag/v1.8.8) (`release-notes`)
- [libgit2 v1.9.8 Release Notes](https://github.com/libgit2/libgit2/releases/tag/v1.9.8) (`release-notes`)
- https://github.com/libgit2/libgit2/commit/668a941d389db2e396ba3609079388d7e9c6e01e (`patch`)
- https://github.com/libgit2/libgit2/commit/9ae03d21340593a40a3113c3089ae63c4353698a (`patch`)
- https://github.com/libgit2/libgit2/blob/49e408b3208bc3093757a1c2db938d3590f3f412/src/libgit2/checkout.c#L1424-L1447 (`technical-description`)
- [VulnCheck Advisory: libgit2 before 1.8.8 and 1.9.8 Symlink Path Traversal via Checkout Directory Cache](https://www.vulncheck.com/advisories/libgit2-before-1.8.8-and-1.9.8-symlink-path-traversal-via-checkout-directory-cache) (`third-party-advisory`)

## Affected packages

- `libgit2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libgit2+in%3Atitle))
  - 1.9.7@master
  - 1.9.7@release-26.05
  - 1.9.7@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603623
