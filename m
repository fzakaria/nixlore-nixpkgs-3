From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libical through 4.0.9 Use-After-Free via Builtin Timezone Location Race
Date: Sat, 02 Jan 2027 13:45:19 +0000
Message-ID: <610581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610581
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0024)

## [CVE-2026-162446](https://tracker.security.nixos.org/suggestions/by-id/103416) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162446))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**libical through 4.0.9 Use-After-Free via Builtin Timezone Location Race**
libical through 4.0.9 contains a use-after-free vulnerability in icaltimezone.c caused by a race between freeing zone->location and unlocked reads in icaltimezone_get_builtin_timezone(). Attackers can supply calendar data with a TZID to multithreaded applications loading builtin timezones concurrently, causing strcmp() to read freed memory and crash.

### References

- https://github.com/libical/libical/pull/1547 (`patch`, `issue-tracking`)
- https://github.com/libical/libical/commit/bd6607e669d0df27470220183124d57d912fcbaa (`patch`)
- https://github.com/libical/libical/blob/v4.0.9/src/libical/icaltimezone.c#L387-L388 (`technical-description`)
- https://github.com/libical/libical/blob/v4.0.9/src/libical/icaltimezone.c#L1484-L1492 (`technical-description`)
- [VulnCheck Advisory: libical through 4.0.9 Use-After-Free via Builtin Timezone Location Race](https://www.vulncheck.com/advisories/libical-through-4.0.9-use-after-free-via-builtin-timezone-location-race) (`third-party-advisory`)

## Affected packages

- `libical` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libical+in%3Atitle))
  - 3.0.20@master
  - 3.0.20@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610581
