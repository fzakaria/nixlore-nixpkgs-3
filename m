From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hamlib before 4.7.0 Stack-based Buffer Overflow via rotctld rotctl_parse
Date: Wed, 23 Dec 2026 14:49:10 +0000
Message-ID: <606494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606494
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4143)

## [CVE-2026-157252](https://tracker.security.nixos.org/suggestions/by-id/99639) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-157252))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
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

**Hamlib before 4.7.0 Stack-based Buffer Overflow via rotctld rotctl_parse**
Hamlib before 4.7.0 contains a stack-based buffer overflow vulnerability in rotctl_parse() that allows remote unauthenticated attackers to overwrite the rotctld stack via unbounded scanf reads. Attackers can send an overlong whitespace-free command argument to the rotctld TCP port, overflowing 128-byte buffers to crash the daemon or potentially execute code.

### References

- https://github.com/Hamlib/Hamlib/pull/1984 (`patch`, `issue-tracking`)
- [Hamlib 4.7.0 Release Notes](https://github.com/Hamlib/Hamlib/releases/tag/4.7.0) (`release-notes`)
- https://github.com/Hamlib/Hamlib/blob/4.6.5/tests/rotctl_parse.c#L782-L786 (`technical-description`)
- https://github.com/Hamlib/Hamlib/commit/330b7912167497a92e5db0ca89080be30a5be7e3 (`patch`)
- [VulnCheck Advisory: Hamlib before 4.7.0 Stack-based Buffer Overflow via rotctld rotctl_parse](https://www.vulncheck.com/advisories/hamlib-before-4.7.0-stack-based-buffer-overflow-via-rotctld-rotctl-parse) (`third-party-advisory`)

## Affected packages

- `hamlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hamlib+in%3Atitle))
  - 3.3@master
  - 3.3@release-26.05
  - 3.3@release-26.11
- `hamlib_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hamlib_3+in%3Atitle))
  - 3.3@master
  - 3.3@release-26.05
  - 3.3@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606494
