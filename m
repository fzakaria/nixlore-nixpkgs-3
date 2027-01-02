From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rumdl 0.1.12 before 0.5.0 Command Execution via Repository-Defined Code Block Tools
Date: Sat, 02 Jan 2027 13:54:52 +0000
Message-ID: <610623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610623
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0065)

## [CVE-2026-163957](https://tracker.security.nixos.org/suggestions/by-id/104412) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163957))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**rumdl 0.1.12 before 0.5.0 Command Execution via Repository-Defined Code Block Tools**
rumdl 0.1.12 before 0.5.0 contains a local command execution vulnerability that allows untrusted repositories to run commands through the code block tools feature. Attackers can define tool commands in a repository's .rumdl.toml that ToolExecutor::execute() runs for matching fenced code blocks when users, CI jobs, or editors run rumdl check or rumdl server.

### References

- [rumdl v0.5.0 Release Notes](https://github.com/rvben/rumdl/releases/tag/v0.5.0) (`release-notes`)
- [VulnCheck Advisory: rumdl 0.1.12 before 0.5.0 Command Execution via Repository-Defined Code Block Tools](https://www.vulncheck.com/advisories/CVE-2026-163957) (`third-party-advisory`)
- https://github.com/rvben/rumdl/commit/3ed4fa4773fb27a72c110acdfee2b7402d6cc924 (`patch`)
- https://github.com/rvben/rumdl/blob/v0.4.5/src/code_block_tools/config.rs#L14-L17 (`technical-description`)
- https://github.com/rvben/rumdl/blob/v0.4.5/src/code_block_tools/config.rs#L336-L340 (`technical-description`)
- https://github.com/rvben/rumdl/blob/v0.4.5/src/code_block_tools/executor.rs#L405-L425 (`technical-description`)

## Affected packages

- `rumdl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rumdl+in%3Atitle))
  - 0.4.4@master
  - 0.4.4@release-26.11

## Affected package maintainers

@kachick, @yzhou216, @faukah, @Hasnep

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610623
