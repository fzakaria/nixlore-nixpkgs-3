From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AsyncSSH 1.13.1 before 2.24.2 Authentication Bypass via Host-Based Authentication
Date: Thu, 17 Dec 2026 12:30:53 +0000
Message-ID: <603667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603667
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3993)

## [CVE-2026-151769](https://tracker.security.nixos.org/suggestions/by-id/92944) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151769))

**7.4 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:H/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**AsyncSSH 1.13.1 before 2.24.2 Authentication Bypass via Host-Based Authentication**
AsyncSSH 1.13.1 before 2.24.2 contains an authentication bypass vulnerability in SSHServerConnection.validate_host_based_auth() that passes the unverified client-claimed host name to validate_host_based_user(). Attackers holding one trusted client host's private key can claim another trusted host's name to log in as users restricted to that host.

### References

- [AsyncSSH v2.24.2 Release Notes](https://github.com/ronf/asyncssh/releases/tag/v2.24.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-q4wc-j7xw-w4wp)](https://github.com/ronf/asyncssh/security/advisories/GHSA-q4wc-j7xw-w4wp) (`vendor-advisory`)
- https://github.com/ronf/asyncssh/blob/v2.24.1/asyncssh/connection.py#L6062-L6102 (`technical-description`)
- https://github.com/ronf/asyncssh/commit/302763acc1a25891db256d7880e8be9efa8a5b4a (`patch`)
- [VulnCheck Advisory: AsyncSSH 1.13.1 before 2.24.2 Authentication Bypass via Host-Based Authentication](https://www.vulncheck.com/advisories/asyncssh-1.13.1-before-2.24.2-authentication-bypass-via-host-based-authentication) (`third-party-advisory`)

## Affected packages

- `python313Packages.asyncssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.asyncssh+in%3Atitle))
  - 2.24.1@master
  - 2.22.0@release-26.05
  - 2.24.1@release-26.11
- `python314Packages.asyncssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.asyncssh+in%3Atitle))
  - 2.24.1@master
  - 2.22.0@release-26.05
  - 2.24.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603667
