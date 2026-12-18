From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SQLite through 3.55.0 Use-After-Free via FTS5 highlight() Forged Cursor ID
Date: Fri, 18 Dec 2026 16:39:08 +0000
Message-ID: <604296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604296
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4082)

## [CVE-2026-154741](https://tracker.security.nixos.org/suggestions/by-id/96745) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154741))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**SQLite through 3.55.0 Use-After-Free via FTS5 highlight() Forged Cursor ID**
SQLite through 3.55.0 built with FTS5 contains a use-after-free vulnerability in fts5ApiCallback() that resolves auxiliary function cursors by forgeable integer IDs. Attackers can supply a crafted database whose external-content view calls highlight() with the active cursor ID, freeing the delimiter string to leak heap bytes or crash.

### References

- https://sqlite.org/src/info/e9fd3210bc (`patch`)
- https://sqlite.org/bugs/forumpost/84df900bc8 (`issue-tracking`)
- https://github.com/sqlite/sqlite/commit/028c36f0c9d947aae67fe00aa37b7464c6596d7a (`patch`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_main.c#L2983-L3006 (`technical-description`)
- https://github.com/sqlite/sqlite/blob/version-3.55.0/ext/fts5/fts5_main.c#L3120-L3126 (`technical-description`)
- [VulnCheck Advisory: SQLite through 3.55.0 Use-After-Free via FTS5 highlight() Forged Cursor ID](https://www.vulncheck.com/advisories/sqlite-through-3.55.0-use-after-free-via-fts5-highlight-forged-cursor-id) (`third-party-advisory`)

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604296
