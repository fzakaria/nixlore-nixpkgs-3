From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC MP4Box through 26.07.0 Use-After-Free in gf_filter_packet_destroy
Date: Thu, 17 Dec 2026 12:34:23 +0000
Message-ID: <603687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603687
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4013)

## [CVE-2026-151975](https://tracker.security.nixos.org/suggestions/by-id/93436) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151975))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**GPAC MP4Box through 26.07.0 Use-After-Free in gf_filter_packet_destroy**
GPAC MP4Box through 26.07.0 contains a use-after-free vulnerability in gf_filter_packet_destroy() that allows attackers to crash the application through failed filter setup. Attackers can supply a crafted scene imported with MP4Box -add referencing a fragment-only or CGI-parameter source URL, causing freed PID structures to be read and MP4Box to crash.

### References

- https://github.com/gpac/gpac/issues/4144 (`issue-tracking`)
- https://github.com/gpac/gpac/commit/e2a3ecb7b3c0d58a074915e735f40b91ae196c81 (`patch`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/filter_core/filter.c#L3655-L3675 (`technical-description`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/filter_core/filter_session.c#L763-L769 (`technical-description`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/filter_core/filter_session.c#L3663-L3686 (`technical-description`)
- [VulnCheck Advisory: GPAC MP4Box through 26.07.0 Use-After-Free in gf_filter_packet_destroy](https://www.vulncheck.com/advisories/gpac-mp4box-through-26.07.0-use-after-free-in-gf-filter-packet-destroy) (`third-party-advisory`)

## Affected packages

- `gpac` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac+in%3Atitle))
  - 26.07.0@master
  - 26.07.0@release-26.05
  - 26.07.0@release-26.11
- `gpac-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac-unstable+in%3Atitle))
  - 26.07.0-unstable-2026-11-18@master
  - 26.07.0-unstable-2026-08-04@release-26.05
  - 26.07.0-unstable-2026-11-18@release-26.11

## Affected package maintainers

@mgdelacroix, @thesn10

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603687
