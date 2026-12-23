From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: olsrd 0.5.6 through 0.9.8 Out-of-bounds Write via olsr_calculate_tc_border
Date: Wed, 23 Dec 2026 14:40:46 +0000
Message-ID: <606446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606446
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4099)

## [CVE-2026-155631](https://tracker.security.nixos.org/suggestions/by-id/97383) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155631))

**7.1 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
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
- Modified Attack Vector (MAV): Adjacent (A)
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

**olsrd 0.5.6 through 0.9.8 Out-of-bounds Write via olsr_calculate_tc_border**
olsrd 0.5.6 through 0.9.8 contains an out-of-bounds write vulnerability in olsr_calculate_tc_border() that uses unchecked TC message border flags as byte indexes. Unauthenticated adjacent attackers acting as symmetric neighbours can send crafted TC messages with invalid border flags to corrupt stack memory and crash the routing daemon.

### References

- https://github.com/OLSR/olsrd/pull/142 (`patch`, `issue-tracking`)
- https://github.com/OLSR/olsrd/blob/v0.9.8/src/tc_set.c#L728-L762 (`technical-description`)
- https://github.com/OLSR/olsrd/commit/14480d50385a1f3b1b9eec1624dd965efbd07796 (`patch`)
- https://github.com/OLSR/olsrd/commit/2ea08e998338a272e24ec5d79c74f8b18c871979 (`patch`)
- [VulnCheck Advisory: olsrd 0.5.6 through 0.9.8 Out-of-bounds Write via olsr_calculate_tc_border](https://www.vulncheck.com/advisories/olsrd-0.5.6-through-0.9.8-out-of-bounds-write-via-olsr-calculate-tc-border) (`third-party-advisory`)

## Affected packages

- `olsrd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+olsrd+in%3Atitle))
  - 0.9.8@master
  - 0.9.8@release-26.05
  - 0.9.8@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606446
