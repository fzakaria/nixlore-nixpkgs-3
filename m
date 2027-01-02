From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libical 4.0.0 through 4.0.9 Heap Out-of-Bounds Read via icaltimezone_fetch_timezone
Date: Sat, 02 Jan 2027 13:45:04 +0000
Message-ID: <610577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610577
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0020)

## [CVE-2026-162451](https://tracker.security.nixos.org/suggestions/by-id/103335) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162451))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:H/UI:N/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**libical 4.0.0 through 4.0.9 Heap Out-of-Bounds Read via icaltimezone_fetch_timezone**
libical 4.0.0 through 4.0.9 contains a heap-based out-of-bounds read in icaltimezone_fetch_timezone() that validates TZif transition type indexes against byte size instead of element count. Attackers who place a crafted TZif file in the zone directory can supply out-of-range type indexes to crash applications or read uninitialized heap data.

### References

- https://github.com/libical/libical/pull/1588 (`patch`, `issue-tracking`)
- https://github.com/libical/libical/blob/v4.0.9/src/libical/icaltimezone_p.c#L513-L543 (`technical-description`)
- https://github.com/libical/libical/blob/v4.0.9/src/libical/icaltimezone_p.c#L729-L734 (`technical-description`)
- [VulnCheck Advisory: libical 4.0.0 through 4.0.9 Heap Out-of-Bounds Read via icaltimezone_fetch_timezone](https://www.vulncheck.com/advisories/libical-4.0.0-through-4.0.9-heap-out-of-bounds-read-via-icaltimezone-fetch-timezone) (`third-party-advisory`)

## Affected packages

- `libical` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libical+in%3Atitle))
  - 3.0.20@master
  - 3.0.20@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610577
