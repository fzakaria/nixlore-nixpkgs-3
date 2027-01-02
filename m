From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Halo 2.20.0 before 2.28.2 Open Redirect via Protocol-Relative redirect_uri
Date: Sat, 02 Jan 2027 13:54:56 +0000
Message-ID: <610624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610624
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0066)

## [CVE-2026-163751](https://tracker.security.nixos.org/suggestions/by-id/104427) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163751))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**Halo 2.20.0 before 2.28.2 Open Redirect via Protocol-Relative redirect_uri**
Halo 2.20.0 before 2.28.2 contains an open redirect vulnerability in HaloServerRequestCache that allows unauthenticated attackers to redirect users by supplying a redirect_uri path beginning with '//'. Attackers can send crafted login links so that after the victim signs in or completes OAuth registration, Halo redirects the browser to an attacker-controlled site.

### References

- https://github.com/halo-dev/halo/pull/10986 (`patch`, `issue-tracking`)
- [VulnCheck Advisory: Halo 2.20.0 before 2.28.2 Open Redirect via Protocol-Relative redirect_uri](https://www.vulncheck.com/advisories/CVE-2026-163751) (`third-party-advisory`)
- [halo v2.28.2 Release Notes](https://github.com/halo-dev/halo/releases/tag/v2.28.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-gj52-hph7-p84x)](https://github.com/halo-dev/halo/security/advisories/GHSA-gj52-hph7-p84x) (`vendor-advisory`)
- https://github.com/halo-dev/halo/commit/62417acf604dcd3a9002be8a95be4696b58d2adc (`patch`)
- https://github.com/halo-dev/halo/blob/v2.28.1/application/src/main/java/run/halo/app/security/HaloServerRequestCache.java#L44-L52 (`technical-description`)
- https://github.com/halo-dev/halo/blob/v2.28.1/application/src/main/java/run/halo/app/security/HaloServerRequestCache.java#L89-L100 (`technical-description`)

## Affected packages

- `halo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+halo+in%3Atitle))
  - 2.28.0@master
  - 2.27.3@release-26.11

## Affected package maintainers

@wangxiaoerYah

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610624
