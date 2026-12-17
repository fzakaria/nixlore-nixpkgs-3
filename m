From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntopng through 7.0 Missing Authorization via REST v2 Alert Delete and Acknowledge Endpoints
Date: Thu, 17 Dec 2026 12:39:44 +0000
Message-ID: <603748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603748
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4072)

## [CVE-2026-154388](https://tracker.security.nixos.org/suggestions/by-id/95763) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154388))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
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

**ntopng through 7.0 Missing Authorization via REST v2 Alert Delete and Acknowledge Endpoints**
ntopng through 7.0 contains a missing authorization vulnerability in the REST v2 delete/am_host/alerts.lua and acknowledge/<type>/alerts.lua endpoints that lets authenticated non-administrator users modify alerts. Attackers without the alerts capability can delete all active monitoring alerts and acknowledge alerts across all hosts, networks and interfaces to hide security events.

### References

- https://github.com/ntop/ntopng/pull/11261 (`patch`, `issue-tracking`)
- https://github.com/ntop/ntopng/commit/2ff378e9e6ff9533727aa180a241a1319c4e32f6 (`patch`)
- https://github.com/ntop/ntopng/commit/8855a1e4557767aff63708888b7844229565fd36 (`patch`)
- https://github.com/ntop/ntopng/blob/7.0/scripts/lua/rest/v2/delete/am_host/alerts.lua#L19-L32 (`technical-description`)
- https://github.com/ntop/ntopng/blob/7.0/scripts/lua/rest/v2/acknowledge/system/alerts.lua#L20-L32 (`technical-description`)
- [VulnCheck Advisory: ntopng through 7.0 Missing Authorization via REST v2 Alert Delete and Acknowledge Endpoints](https://www.vulncheck.com/advisories/ntopng-through-7.0-missing-authorization-via-rest-v2-alert-delete-and-acknowledge-endpoints) (`third-party-advisory`)

## Affected packages

- `ntopng` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ntopng+in%3Atitle))
  - 7.0@master
  - 6.6@release-26.05
  - 7.0@release-26.11

## Affected package maintainers

@bjornfor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603748
