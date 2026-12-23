From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Addressable 2.0.0 before 2.10.0 Interpretation Conflict via normalized_host Decoding
Date: Wed, 23 Dec 2026 14:44:43 +0000
Message-ID: <606464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606464
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4114)

## [CVE-2026-156550](https://tracker.security.nixos.org/suggestions/by-id/98034) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156550))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Addressable 2.0.0 before 2.10.0 Interpretation Conflict via normalized_host Decoding**
Addressable 2.0.0 before 2.10.0 contains an interpretation conflict vulnerability in Addressable::URI#normalized_host that double pct-decodes hosts and retains decoded colons or brackets in registered names. Attackers can supply crafted hosts with encoded colons, double-encoded dots, or fullwidth colons to bypass host and port policy checks and redirect requests to blocked loopback services.

### References

- https://github.com/sporkmonger/addressable/blob/addressable-2.10.0/CHANGELOG.md (`release-notes`)
- [GitHub Security Advisory (GHSA-w5p3-7836-69vh)](https://github.com/sporkmonger/addressable/security/advisories/GHSA-w5p3-7836-69vh) (`vendor-advisory`)
- https://github.com/sporkmonger/addressable/commit/adbbaa397c75a005773b65460da63c72d90603c2 (`patch`)
- https://github.com/sporkmonger/addressable/blob/addressable-2.9.2/lib/addressable/uri.rb#L1134-L1158 (`technical-description`)
- [VulnCheck Advisory: Addressable 2.0.0 before 2.10.0 Interpretation Conflict via normalized_host Decoding](https://www.vulncheck.com/advisories/addressable-2.0.0-before-2.10.0-interpretation-conflict-via-normalized-host-decoding) (`third-party-advisory`)

## Affected packages

- `rubyPackages.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.addressable+in%3Atitle))
  - 2.8.7@master
  - 2.8.7@release-26.05
  - 2.8.7@release-26.11
- `rubyPackages_3_3.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.addressable+in%3Atitle))
  - 2.8.7@release-26.05
- `rubyPackages_3_4.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.addressable+in%3Atitle))
  - 2.8.7@master
  - 2.8.7@release-26.05
  - 2.8.7@release-26.11
- `rubyPackages_4_0.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.addressable+in%3Atitle))
  - 2.8.7@master
  - 2.8.7@release-26.05
  - 2.8.7@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606464
