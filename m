From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kamailio: security issues < 6.1.6
Date: Wed, 23 Dec 2026 14:33:16 +0000
Message-ID: <606439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606439
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4095)

## [CVE-2026-155679](https://tracker.security.nixos.org/suggestions/by-id/96786) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155679))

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

**Kamailio before 6.0.9 and 6.1.6 Stack Buffer Overflow via lcr load_gws**
Kamailio before 6.0.9 and 6.1.0 before 6.1.6 contains a stack-based buffer overflow in the lcr module that allows remote unauthenticated attackers to overflow matched_gws without bounds checking. Attackers can send a SIP request whose Request-URI user part matches rules yielding over 129 gateway targets, crashing the Kamailio worker process.

### References

- https://github.com/kamailio/kamailio/pull/5076 (`patch`, `issue-tracking`)
- [kamailio 6.0.9 Release Notes](https://github.com/kamailio/kamailio/releases/tag/6.0.9) (`release-notes`)
- [kamailio 6.1.6 Release Notes](https://github.com/kamailio/kamailio/releases/tag/6.1.6) (`release-notes`)
- https://github.com/kamailio/kamailio/commit/2035c1586c956cee382591ffe4a80ae27dc5daf7 (`patch`)
- https://github.com/kamailio/kamailio/commit/294f25a0f9d78d38765a9782bf410604ab6b393b (`patch`)
- https://github.com/kamailio/kamailio/commit/5b354d61de2c34680f5cee97574f906065f61cad (`patch`)
- https://github.com/CaffinatedSquirrel-OG/advisories/blob/main/2026-12-kamailio-lcr.md (`technical-description`)
- https://github.com/kamailio/kamailio/blob/6.1.5/src/modules/lcr/lcr_mod.c#L2341-L2350 (`technical-description`)
- https://github.com/kamailio/kamailio/blob/6.1.5/src/modules/lcr/lcr_mod.c#L2480-L2498 (`technical-description`)
- [VulnCheck Advisory: Kamailio before 6.0.9 and 6.1.6 Stack Buffer Overflow via lcr load_gws](https://www.vulncheck.com/advisories/kamailio-before-6.0.9-and-6.1.6-stack-buffer-overflow-via-lcr-load-gws) (`third-party-advisory`)

## [CVE-2026-155636](https://tracker.security.nixos.org/suggestions/by-id/97369) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155636))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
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

**Kamailio before 6.0.9 and 6.1.6 Improper Input Validation via ipops is_ip_rfc1918**
Kamailio before 6.0.9 and 6.1.0 before 6.1.6 contains an improper input validation vulnerability in the ipops is_ip_rfc1918() function that reports any string beginning with a private IPv4 address as RFC 1918. Remote unauthenticated attackers can send SIP requests with a Request-URI host like a private-address-prefixed DNS name to bypass private-destination routing checks and forward requests to public addresses.

### References

- https://github.com/kamailio/kamailio/pull/5045 (`patch`, `issue-tracking`)
- https://github.com/kamailio/kamailio/issues/5177 (`issue-tracking`)
- [kamailio 6.0.9 Release Notes](https://github.com/kamailio/kamailio/releases/tag/6.0.9) (`release-notes`)
- [kamailio 6.1.6 Release Notes](https://github.com/kamailio/kamailio/releases/tag/6.1.6) (`release-notes`)
- https://github.com/kamailio/kamailio/commit/51fffc1298cb6606e206cafbfe49acd1649f5f82 (`patch`)
- https://github.com/kamailio/kamailio/commit/6d4b77ab527239a45462288484d2428796f5ba79 (`patch`)
- https://github.com/kamailio/kamailio/commit/8404aa3ae5090661ac008944b012137273d1237f (`patch`)
- https://github.com/kamailio/kamailio/blob/6.1.5/src/modules/ipops/rfc1918_parser.rl#L5-L42 (`technical-description`)
- [VulnCheck Advisory: Kamailio before 6.0.9 and 6.1.6 Improper Input Validation via ipops is_ip_rfc1918](https://www.vulncheck.com/advisories/kamailio-before-6.0.9-and-6.1.6-improper-input-validation-via-ipops-is-ip-rfc1918) (`third-party-advisory`)

## Affected packages

- `kamailio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kamailio+in%3Atitle))
  - 6.1.3@master
  - 6.1.3@release-26.05
  - 6.1.3@release-26.11

## Affected package maintainers

@mawis

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606439
