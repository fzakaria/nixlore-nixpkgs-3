From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dufs before 0.48.0 Log Injection via Authorization Username in $remote_user
Date: Sat, 02 Jan 2027 13:45:40 +0000
Message-ID: <610586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610586
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0029)

## [CVE-2026-162580](https://tracker.security.nixos.org/suggestions/by-id/103565) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162580))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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

**dufs before 0.48.0 Log Injection via Authorization Username in $remote_user**
dufs before 0.48.0 contains a log injection vulnerability in HttpLogger::data() that allows unauthenticated attackers to forge access log entries via unsanitized usernames in $remote_user. Attackers can send Basic or Digest Authorization headers with newline, carriage return, or terminal escape characters to fabricate log entries attributed to any user and IP address.

### References

- https://github.com/sigoden/dufs/pull/827 (`patch`, `issue-tracking`)
- [dufs v0.48.0 Release Notes](https://github.com/sigoden/dufs/releases/tag/v0.48.0) (`release-notes`)
- https://github.com/sigoden/dufs/blob/v0.47.0/src/auth.rs#L464-L476 (`technical-description`)
- https://github.com/sigoden/dufs/blob/v0.47.0/src/http_logger.rs#L52-L58 (`technical-description`)
- https://github.com/sigoden/dufs/commit/bea527894c77e21d1d2d1b6c73053ee155c8220d (`patch`)
- [VulnCheck Advisory: dufs before 0.48.0 Log Injection via Authorization Username in $remote_user](https://www.vulncheck.com/advisories/dufs-before-0.48.0-log-injection-via-authorization-username-in-remote-user) (`third-party-advisory`)

## Affected packages

- `dufs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dufs+in%3Atitle))
  - 0.49.0@master
  - 0.47.0@release-26.11

## Affected package maintainers

@holymonson, @font44

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610586
