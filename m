From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sing-box before 1.14.12 and 1.15.0-beta.7 Routing Rule Bypass via Trailing Dot
Date: Wed, 30 Dec 2026 06:43:30 +0000
Message-ID: <609318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609318
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4155)

## [CVE-2026-161951](https://tracker.security.nixos.org/suggestions/by-id/103185) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-161951))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**sing-box before 1.14.12 and 1.15.0-beta.7 Routing Rule Bypass via Trailing Dot**
sing-box before 1.14.12 and 1.15.0-alpha.1 before 1.15.0-beta.7 contains a routing rule bypass vulnerability because domain matchers in route/rule/rule_item_domain.go do not strip trailing dots. Clients connecting through an inbound can request a fully qualified domain with a trailing dot to evade domain, domain_suffix, domain_keyword, domain_regex, AdGuard and reject rules, reaching blocked destinations.

### References

- [sing-box v1.14.12 Release Notes](https://github.com/SagerNet/sing-box/releases/tag/v1.14.12) (`release-notes`)
- https://github.com/SagerNet/sing-box/commit/41d2ee50e65587708c2c01971147d1b733d99a4d (`patch`)
- https://github.com/SagerNet/sing-box/blob/v1.14.11/route/rule/rule_item_domain.go#L61-L72 (`technical-description`)
- [VulnCheck Advisory: sing-box before 1.14.12 and 1.15.0-beta.7 Routing Rule Bypass via Trailing Dot](https://www.vulncheck.com/advisories/sing-box-before-1.14.12-and-1.15.0-beta.7-routing-rule-bypass-via-trailing-dot) (`third-party-advisory`)

## Affected packages

- `sing-box` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sing-box+in%3Atitle))
  - 1.14.12@master
  - 1.13.19@release-26.05
  - 1.14.7@release-26.11

## Affected package maintainers

@Prince213, @Moraxyc, @NickCao

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609318
