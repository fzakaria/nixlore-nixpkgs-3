From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wakapi 2.17.6 before 2.19.0 Insufficient Session Expiration via Cached API Key Lookup
Date: Wed, 23 Dec 2026 14:44:15 +0000
Message-ID: <606456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606456
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4107)

## [CVE-2026-156299](https://tracker.security.nixos.org/suggestions/by-id/97760) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156299))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Wakapi 2.17.6 before 2.19.0 Insufficient Session Expiration via Cached API Key Lookup**
Wakapi 2.17.6 before 2.19.0 contains an insufficient session expiration vulnerability in UserService.GetUserByKey that caches additional API key lookups without eviction when ApiKeyService.Delete removes keys. Attackers holding a recently used, later deleted API key can keep authenticating, including on full-access routes, until the one-hour cache entry expires.

### References

- [Wakapi 2.19.0 Release Notes](https://github.com/muety/wakapi/releases/tag/2.19.0) (`release-notes`)
- https://github.com/muety/wakapi/blob/2.18.2/services/user.go#L106-L129 (`technical-description`)
- https://github.com/muety/wakapi/commit/ee95a3fb8f9bfd6cc93dd38b3a0ec5afb64e7185 (`patch`)
- [VulnCheck Advisory: Wakapi 2.17.6 before 2.19.0 Insufficient Session Expiration via Cached API Key Lookup](https://www.vulncheck.com/advisories/wakapi-2.17.6-before-2.19.0-insufficient-session-expiration-via-cached-api-key-lookup) (`third-party-advisory`)

## Affected packages

- `wakapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wakapi+in%3Atitle))
  - 2.19.1@master
  - 2.17.6@release-26.05
  - 2.18.2@release-26.11

## Affected package maintainers

@t4ccer, @isabelroses

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606456
