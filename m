From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stump before 0.1.15 Missing Authorization via GraphQL Library.series Resolver
Date: Thu, 17 Dec 2026 12:37:45 +0000
Message-ID: <603726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603726
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4050)

## [CVE-2026-152920](https://tracker.security.nixos.org/suggestions/by-id/94596) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152920))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Stump before 0.1.15 Missing Authorization via GraphQL Library.series Resolver**
Stump before 0.1.15 contains a missing authorization vulnerability in its GraphQL API that allows authenticated users to bypass per-user age restrictions and hidden-library filtering. Attackers with age-restricted accounts can send libraryById queries selecting series or queries selecting a series' oneshot book to retrieve restricted series and book metadata.

### References

- [Stump v0.1.15 Release Notes](https://github.com/stumpapp/stump/releases/tag/v0.1.15) (`release-notes`)
- https://github.com/stumpapp/stump/commit/b120c6a4148d7ba23655ba8957243d4eb8e128ed (`patch`)
- https://github.com/stumpapp/stump/blob/v0.1.14/crates/graphql/src/object/series.rs#L96-L111 (`technical-description`)
- https://github.com/stumpapp/stump/blob/v0.1.14/crates/graphql/src/object/library.rs#L251-L268 (`technical-description`)
- [VulnCheck Advisory: Stump before 0.1.15 Missing Authorization via GraphQL Library.series Resolver](https://www.vulncheck.com/advisories/stump-before-0.1.15-missing-authorization-via-graphql-library-series-resolver) (`third-party-advisory`)

## Affected packages

- `stump` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+stump+in%3Atitle))
  - 0.1.14@master
  - 0.1.14@release-26.11

## Affected package maintainers

@jvanbruegge, @stepbrobd, @tr3foil

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603726
