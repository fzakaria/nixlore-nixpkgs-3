From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lighttpd through 1.4.85 Denial of Service via mod_webdav LOCK Timeout Header
Date: Thu, 17 Dec 2026 12:38:06 +0000
Message-ID: <603730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603730
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4054)

## [CVE-2026-152877](https://tracker.security.nixos.org/suggestions/by-id/94781) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152877))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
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

**lighttpd through 1.4.85 Denial of Service via mod_webdav LOCK Timeout Header**
lighttpd through 1.4.85 contains an infinite loop vulnerability in mod_webdav_lock() that allows unauthenticated attackers to hang the server via a malformed Timeout header. Attackers can send a LOCK request with a comma-separated Timeout value not in Second-N form, stalling the single event loop and stopping all request handling until restart.

### References

- https://github.com/lighttpd/lighttpd1.4/blob/lighttpd-1.4.85/src/mod_webdav.c#L5759-L5790 (`technical-description`)
- [VulnCheck Advisory: lighttpd through 1.4.85 Denial of Service via mod_webdav LOCK Timeout Header](https://www.vulncheck.com/advisories/lighttpd-through-1.4.85-denial-of-service-via-mod-webdav-lock-timeout-header) (`third-party-advisory`)

## Affected packages

- `lighttpd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lighttpd+in%3Atitle))
  - 1.4.85@master
  - 1.4.85@release-26.05
  - 1.4.85@release-26.11

## Affected package maintainers

@brechtcs, @bjornfor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603730
