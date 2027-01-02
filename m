From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Halo 2.20.16 before 2.28.2 Password Hash Disclosure via User Enable/Disable Endpoints
Date: Sat, 02 Jan 2027 13:45:24 +0000
Message-ID: <610582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610582
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0025)

## [CVE-2026-162493](https://tracker.security.nixos.org/suggestions/by-id/103458) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162493))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Halo 2.20.16 before 2.28.2 Password Hash Disclosure via User Enable/Disable Endpoints**
Halo 2.20.16 before 2.28.2 contains an information disclosure vulnerability in handleEnableUser() and handleDisableUser() that returns unredacted User extensions including credentials. Authenticated operators with enable or disable permissions can call the users enable or disable endpoints to obtain Argon2 password hashes and encrypted TOTP secrets for offline cracking.

### References

- https://github.com/halo-dev/halo (`product`)
- [Pull Request #10981](https://github.com/halo-dev/halo/pull/10981) (`patch`, `issue-tracking`)
- [halo v2.28.2 Release Notes](https://github.com/halo-dev/halo/releases/tag/v2.28.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-qp87-6wrh-5xg3)](https://github.com/halo-dev/halo/security/advisories/GHSA-qp87-6wrh-5xg3) (`vendor-advisory`, `exploit`)
- [Patch Commit](https://github.com/halo-dev/halo/commit/4017b244606b9c03651d2845f2f5830f91e4e4e9) (`patch`)
- [VulnCheck Advisory: Halo 2.20.16 before 2.28.2 Password Hash Disclosure via User Enable/Disable Endpoints](https://www.vulncheck.com/advisories/halo-2.20.16-before-2.28.2-password-hash-disclosure-via-user-enable-disable-endpoints) (`third-party-advisory`)
- https://github.com/halo-dev/halo/blob/v2.28.1/application/src/main/java/run/halo/app/core/endpoint/console/ConsoleUserEndpoint.java#L73-L94 (`technical-description`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/610582
