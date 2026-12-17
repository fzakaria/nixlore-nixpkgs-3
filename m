From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parsimonious through 0.11.0 Denial of Service via Uncontrolled Recursion in Expression.match_core
Date: Thu, 17 Dec 2026 12:33:22 +0000
Message-ID: <603682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603682
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4008)

## [CVE-2026-151966](https://tracker.security.nixos.org/suggestions/by-id/93336) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151966))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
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

**Parsimonious through 0.11.0 Denial of Service via Uncontrolled Recursion in Expression.match_core**
Parsimonious through 0.11.0 contains an uncontrolled recursion vulnerability in Expression.match_core() that allows remote attackers to crash parsing requests by supplying deeply nested input. Attackers can submit roughly 500 bytes of nested text to Grammar.parse() or Expression.match(), raising an unhandled RecursionError that escapes ParseError handling and aborts the request.

### References

- https://github.com/erikrose/parsimonious/issues/262 (`issue-tracking`)
- https://github.com/erikrose/parsimonious/blob/eb79639859a9697a86c0992a045174a8856b5fb0/parsimonious/exceptions.py#L6-L11 (`technical-description`)
- https://github.com/erikrose/parsimonious/blob/eb79639859a9697a86c0992a045174a8856b5fb0/parsimonious/expressions.py#L149-L205 (`technical-description`)
- https://github.com/erikrose/parsimonious/blob/eb79639859a9697a86c0992a045174a8856b5fb0/parsimonious/expressions.py#L357-L367 (`technical-description`)
- [VulnCheck Advisory: Parsimonious through 0.11.0 Denial of Service via Uncontrolled Recursion in Expression.match_core](https://www.vulncheck.com/advisories/parsimonious-through-0.11.0-denial-of-service-via-uncontrolled-recursion-in-expression-match-core) (`third-party-advisory`)

## Affected packages

- `python313Packages.parsimonious` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.parsimonious+in%3Atitle))
  - 0.11.0@master
  - 0.11.0@release-26.05
  - 0.11.0@release-26.11
- `python314Packages.parsimonious` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.parsimonious+in%3Atitle))
  - 0.11.0@master
  - 0.11.0@release-26.05
  - 0.11.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603682
