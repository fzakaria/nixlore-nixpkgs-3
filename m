From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd through 2.12.2 Heap-based Buffer Overflow via FT RIC Response
Date: Sat, 02 Jan 2027 13:45:46 +0000
Message-ID: <610588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610588
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0031)

## [CVE-2026-162676](https://tracker.security.nixos.org/suggestions/by-id/103686) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162676))

**6.9 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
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

**hostapd through 2.12.2 Heap-based Buffer Overflow via FT RIC Response**
hostapd through 2.12.2 with Fast BSS Transition enabled contains a heap-based buffer overflow in send_assoc_resp() that allows authenticated stations to write past the (Re)Association Response buffer. Stations holding a valid FT key can send a Reassociation Request with many RIC resource requests, causing unchecked HT, VHT, HE, WMM and other elements to corrupt heap memory and crash hostapd.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n6757 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=9031a4208e8a9c9bcae74db90f5362c9e304c14c (`patch`)
- [VulnCheck Advisory: hostapd through 2.12.2 Heap-based Buffer Overflow via FT RIC Response](https://www.vulncheck.com/advisories/hostapd-through-2.12.2-heap-based-buffer-overflow-via-ft-ric-response) (`third-party-advisory`)

## Affected packages

- `hostapd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hostapd+in%3Atitle))
  - 2.12@master
  - 2.12@release-26.11

## Affected package maintainers

@oddlama

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610588
