From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blocky before 0.38.0 Client IP Spoofing via X-Forwarded-For Header
Date: Thu, 17 Dec 2026 12:36:49 +0000
Message-ID: <603719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603719
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4044)

## [CVE-2026-152626](https://tracker.security.nixos.org/suggestions/by-id/94354) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152626))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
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
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Blocky before 0.38.0 Client IP Spoofing via X-Forwarded-For Header**
Blocky before 0.38.0 contains a client IP spoofing vulnerability in HTTPClientIP() in util/http.go that allows unauthenticated remote attackers to impersonate other clients by trusting forwarding headers without verifying the peer is a trusted proxy. Attackers can send forged X-Forwarded-For or Forwarded headers to the /dns-query endpoint or REST API query handler to bypass per-client DNS filtering, consume another client's rate-limit quota, and distort query statistics.

### References

- [blocky v0.38.0 Release Notes](https://github.com/0xERR0R/blocky/releases/tag/v0.38.0) (`release-notes`)
- https://github.com/0xERR0R/blocky/blob/v0.37.0/util/http.go#L140-L172 (`technical-description`)
- [GitHub Security Advisory (GHSA-x89x-9x44-rqv9)](https://github.com/0xERR0R/blocky/security/advisories/GHSA-x89x-9x44-rqv9) (`vendor-advisory`)
- https://github.com/0xERR0R/blocky/commit/bd98e738947ba8392ce571f0e5244a02fa7f72c8 (`patch`)
- [VulnCheck Advisory: Blocky before 0.38.0 Client IP Spoofing via X-Forwarded-For Header](https://www.vulncheck.com/advisories/blocky-before-0.38.0-client-ip-spoofing-via-x-forwarded-for-header) (`third-party-advisory`)

## Affected packages

- `blocky` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+blocky+in%3Atitle))
  - 0.38.0@master
  - 0.29.0@release-26.05
  - 0.38.0@release-26.11

## Affected package maintainers

@kuflierl, @ratsclub

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603719
