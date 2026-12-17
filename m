From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Memcached 1.6.40 before 1.6.47 Out-of-Bounds Read via ms Command Logging
Date: Thu, 17 Dec 2026 12:34:43 +0000
Message-ID: <603691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603691
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4017)

## [CVE-2026-151645](https://tracker.security.nixos.org/suggestions/by-id/93587) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151645))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Memcached 1.6.40 before 1.6.47 Out-of-Bounds Read via ms Command Logging**
Memcached 1.6.40 before 1.6.47 contains an out-of-bounds read vulnerability in process_mset_cmd_start() that allows unauthenticated attackers to crash the server by triggering a failed ms command log. Attackers can connect a 'watch mutations' watcher and send an ms command with an oversized value length, causing a segmentation fault that empties the cache and disconnects every client.

### References

- [memcached 1.6.47 Release Notes](https://github.com/memcached/memcached/releases/tag/1.6.47) (`release-notes`)
- https://github.com/memcached/memcached/wiki/ReleaseNotes1647 (`release-notes`)
- https://github.com/memcached/memcached/blob/1.6.46/logger.c#L219-L223 (`technical-description`)
- https://github.com/memcached/memcached/blob/1.6.46/proto_parser.c#L1381-L1383 (`technical-description`)
- https://github.com/memcached/memcached/commit/00b9fe459032593bac530db230ec34adece9619b (`patch`)
- [VulnCheck Advisory: Memcached 1.6.40 before 1.6.47 Out-of-Bounds Read via ms Command Logging](https://www.vulncheck.com/advisories/memcached-1.6.40-before-1.6.47-out-of-bounds-read-via-ms-command-logging) (`third-party-advisory`)

## Affected packages

- `memcached` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+memcached+in%3Atitle))
  - 1.6.45@master
  - 1.6.45@release-26.05
  - 1.6.45@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603691
