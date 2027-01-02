From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CivetWeb through 1.16 HTTP Response Header Injection via Directory Redirect
Date: Sat, 02 Jan 2027 13:54:07 +0000
Message-ID: <610616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610616
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0058)

## [CVE-2025-71509](https://tracker.security.nixos.org/suggestions/by-id/104319) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71509))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:N/SC:N/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**CivetWeb through 1.16 HTTP Response Header Injection via Directory Redirect**
CivetWeb through 1.16 contains an HTTP response header injection vulnerability in src/civetweb.c that allows unauthenticated remote attackers to inject headers via percent-encoded CRLF in query strings. When decode_query_string is enabled, attackers can craft links to directories lacking a trailing slash so the redirect Location header delivers attacker-chosen headers such as Set-Cookie to victims.

### References

- https://github.com/civetweb/civetweb/pull/1341 (`patch`, `issue-tracking`)
- [VulnCheck Advisory: CivetWeb through 1.16 HTTP Response Header Injection via Directory Redirect](https://www.vulncheck.com/advisories/CVE-2025-71509) (`third-party-advisory`)
- https://github.com/civetweb/civetweb/blob/v1.16/src/civetweb.c#L14767-L14773 (`technical-description`)
- https://github.com/civetweb/civetweb/blob/v1.16/src/civetweb.c#L15242-L15265 (`technical-description`)
- https://github.com/civetweb/civetweb/commit/a99004260461954952c87280947e1a949390b914 (`patch`)

## Affected packages

- `civetweb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+civetweb+in%3Atitle))
  - 1.16@master
  - 1.16@release-26.11

## Affected package maintainers

@jlesquembre

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610616
