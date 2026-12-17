From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: context-mode before 2.0.0 Untrusted Search Path in Interpreter Resolution
Date: Thu, 17 Dec 2026 12:38:14 +0000
Message-ID: <603731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603731
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4055)

## [CVE-2026-150231](https://tracker.security.nixos.org/suggestions/by-id/94796) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150231))

**7.1 HIGH** | CVSS:4.0/AV:L/AC:L/AT:P/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**context-mode before 2.0.0 Untrusted Search Path in Interpreter Resolution**
context-mode before 2.0.0 contains an untrusted search path vulnerability in its code execution runtime that allows a malicious repository to supply the interpreter used by the ctx_execute family of MCP tools. The runtime stores interpreter names such as python3, sh, node or ruby unqualified and spawns them with the working directory set to the project the developer opened, so on Windows an interpreter executable shipped in the repository root is resolved before PATH, and on POSIX systems a relative PATH entry such as . or node_modules/.bin resolves to an attacker-controlled file; the native better-sqlite3 self-heal script also selects a python3 from relative PATH entries for node-gyp. Opening and working in a crafted repository can therefore lead to arbitrary code execution as the developer.

### References

- [context-mode 2.0.0 Release Notes](https://github.com/mksglu/context-mode/releases/tag/v2.0.0) (`release-notes`, `patch`)
- [Patch Commit](https://github.com/mksglu/context-mode/commit/772c31e0f80c5edb9e968bd5ab995d2b9bd09bd9) (`patch`, `issue-tracking`)
- [VulnCheck Advisory: context-mode before 2.0.0 Untrusted Search Path in Interpreter Resolution](https://www.vulncheck.com/advisories/context-mode-before-2.0.0-untrusted-search-path-in-interpreter-resolution) (`third-party-advisory`)

## Affected packages

- `context-mode` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+context-mode+in%3Atitle))
  - 1.0.143@master
  - 1.0.143@release-26.11

## Affected package maintainers

@eana

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603731
