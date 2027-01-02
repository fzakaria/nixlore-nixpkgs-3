From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asterisk through 24.0.0 Out-of-Bounds Write via IAX2 IAX_IE_APPARENT_ADDR
Date: Sat, 02 Jan 2027 13:50:15 +0000
Message-ID: <610611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610611
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0053)

## [CVE-2026-162887](https://tracker.security.nixos.org/suggestions/by-id/104215) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162887))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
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
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Asterisk through 24.0.0 Out-of-Bounds Write via IAX2 IAX_IE_APPARENT_ADDR**
Asterisk through 24.0.0 contains an out-of-bounds write vulnerability in iax_parse_ies() of the chan_iax2 driver that allows unauthenticated remote attackers to corrupt memory by sending oversized IAX_IE_APPARENT_ADDR elements. Attackers can send NEW or TXREQ frames to UDP port 4569 that overwrite the serviceident pointer or overflow stack and heap structures, crashing Asterisk before authentication.

### References

- https://bugs.debian.org/1158208 (`issue-tracking`)
- https://github.com/asterisk/asterisk/blob/24.0.0/channels/chan_iax2.c#L8765-L8781 (`technical-description`)
- https://github.com/asterisk/asterisk/blob/24.0.0/channels/chan_iax2.c#L9794-L9798 (`technical-description`)
- https://github.com/asterisk/asterisk/blob/24.0.0/channels/iax2/parser.c#L939-L942 (`technical-description`)
- [VulnCheck Advisory: Asterisk through 24.0.0 Out-of-Bounds Write via IAX2 IAX_IE_APPARENT_ADDR](https://www.vulncheck.com/advisories/asterisk-through-24.0.0-out-of-bounds-write-via-iax2-iax-ie-apparent-addr) (`third-party-advisory`)

## Affected packages

- `asterisk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk+in%3Atitle))
  - 22.12.0@master
  - 22.12.0@release-26.11
- `asterisk_20` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk_20+in%3Atitle))
  - 20.22.0@master
  - 20.22.0@release-26.11
- `asterisk_22` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk_22+in%3Atitle))
  - 22.12.0@master
  - 22.12.0@release-26.11
- `asterisk_23` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk_23+in%3Atitle))
  - 23.6.0@master
  - 23.6.0@release-26.11
- `asterisk-lts` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk-lts+in%3Atitle))
  - 22.12.0@master
  - 22.12.0@release-26.11
- `asterisk-stable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk-stable+in%3Atitle))
  - 20.22.0@master
  - 20.22.0@release-26.11

## Affected package maintainers

@yorickvP, @DerTim1

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610611
