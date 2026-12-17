From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avahi through 0.9-rc5 Cache Poisoning via Stale Wide-Area DNS-SD Lookups
Date: Thu, 17 Dec 2026 12:35:36 +0000
Message-ID: <603702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603702
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4028)

## [CVE-2026-152646](https://tracker.security.nixos.org/suggestions/by-id/93806) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152646))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**Avahi through 0.9-rc5 Cache Poisoning via Stale Wide-Area DNS-SD Lookups**
Avahi through 0.9-rc5 contains an improper verification of communication channel source vulnerability in avahi-core/wide-area.c that allows remote attackers to inject records into the wide-area cache. Attackers can send forged responses matching transaction IDs of completed or timed-out lookups, which handle_packet() accepts without sender or question checks, poisoning wide-area service discovery results.

### References

- https://github.com/avahi/avahi/issues/1041 (`issue-tracking`)
- https://github.com/avahi/avahi/blob/v0.9-rc5/avahi-core/wide-area.c#L201-L210 (`technical-description`)
- https://github.com/avahi/avahi/blob/v0.9-rc5/avahi-core/wide-area.c#L558-L560 (`technical-description`)
- https://github.com/avahi/avahi/blob/v0.9-rc5/avahi-core/wide-area.c#L600-L615 (`technical-description`)
- [VulnCheck Advisory: Avahi through 0.9-rc5 Cache Poisoning via Stale Wide-Area DNS-SD Lookups](https://www.vulncheck.com/advisories/avahi-through-0.9-rc5-cache-poisoning-via-stale-wide-area-dns-sd-lookups) (`third-party-advisory`)

## Affected packages

- `avahi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+avahi+in%3Atitle))
  - 0.8@master
  - 0.8@release-26.05
  - 0.8@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603702
