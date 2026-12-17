From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm from 11.5.3 before 11.28.5 Lockfile Verifier Bypass via Variations Resolution
Date: Thu, 17 Dec 2026 12:34:20 +0000
Message-ID: <603686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603686
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4012)

## [CVE-2026-151531](https://tracker.security.nixos.org/suggestions/by-id/93418) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151531))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**pnpm from 11.5.3 before 11.28.5 Lockfile Verifier Bypass via Variations Resolution**
pnpm from 11.5.3 before 11.28.5 contains a verification bypass that lets attackers evade tarball URL binding by wrapping attacker tarballs in variations resolutions within pnpm-lock.yaml. Attackers can submit a crafted lockfile impersonating an allowBuilds-approved package like esbuild, causing CI/CD pnpm install to run malicious lifecycle scripts.

### References

- [GitHub Security Advisory (GHSA-vhr2-359g-qgjm)](https://github.com/pnpm/pnpm/security/advisories/GHSA-vhr2-359g-qgjm) (`vendor-advisory`)
- [VulnCheck Advisory: pnpm from 11.5.3 before 11.28.5 Lockfile Verifier Bypass via Variations Resolution](https://www.vulncheck.com/advisories/pnpm-from-11.5.3-before-11.28.5-lockfile-verifier-bypass-via-variations-resolution) (`third-party-advisory`)

## Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle))
  - 12.9.0@master
  - 11.27.0@release-26.05
  - 12.9.0@release-26.11
- `pnpm_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_8+in%3Atitle))
  - 8.15.9@release-26.05
- `pnpm_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_9+in%3Atitle))
  - 9.15.9@release-26.05
- `pnpm_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10+in%3Atitle))
  - 10.34.7@master
  - 10.34.0@release-26.05
  - 10.34.7@release-26.11
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle))
  - 11.27.0@master
  - 11.27.0@release-26.05
  - 11.27.0@release-26.11
- `pnpm_12` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_12+in%3Atitle))
  - 12.9.0@master
  - 12.9.0@release-26.05
  - 12.9.0@release-26.11
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle))
  - 10.29.2@master
  - 10.29.2@release-26.05
  - 10.29.2@release-26.11
- `pnpm_10_34_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_34_0+in%3Atitle))
  - 10.34.0@master
  - 10.34.0@release-26.11
- `pnpm_10_latest` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_latest+in%3Atitle))
  - 10.34.5@release-26.05

## Affected package maintainers

@Scrumplex, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603686
