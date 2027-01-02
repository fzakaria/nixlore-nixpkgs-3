From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MediaMTX 1.6.0 before 1.22.0 Authentication Bypass via all_others Path Legacy Credentials
Date: Sat, 02 Jan 2027 13:45:01 +0000
Message-ID: <610576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610576
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0019)

## [CVE-2026-162436](https://tracker.security.nixos.org/suggestions/by-id/103246) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162436))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**MediaMTX 1.6.0 before 1.22.0 Authentication Bypass via all_others Path Legacy Credentials**
MediaMTX 1.6.0 before 1.22.0 contains an authentication bypass vulnerability in Path.validate() that converts deprecated per-path credentials into rules matching every path for all_others entries. Unauthenticated remote clients can read protected live streams, play back recordings, and publish to protected paths without configured credentials or IP restrictions.

### References

- [MediaMTX v1.22.0 Release Notes](https://github.com/bluenviron/mediamtx/releases/tag/v1.22.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-382v-qmrx-9qqg)](https://github.com/bluenviron/mediamtx/security/advisories/GHSA-382v-qmrx-9qqg) (`vendor-advisory`)
- https://github.com/bluenviron/mediamtx/blob/v1.21.4/internal/conf/path.go#L929-L998 (`technical-description`)
- https://github.com/bluenviron/mediamtx/commit/bec1977c316c1c19251e783476e070eafd2d6e6b (`patch`)
- [VulnCheck Advisory: MediaMTX 1.6.0 before 1.22.0 Authentication Bypass via all_others Path Legacy Credentials](https://www.vulncheck.com/advisories/mediamtx-1.6.0-before-1.22.0-authentication-bypass-via-all-others-path-legacy-credentials) (`third-party-advisory`)

## Affected packages

- `mediamtx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mediamtx+in%3Atitle))
  - 1.21.1@master
  - 1.21.1@release-26.11

## Affected package maintainers

@fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610576
