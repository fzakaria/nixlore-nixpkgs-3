From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant 2.12 through 2.12.2 Type Confusion via P2P2 PASN Authentication Frame 1
Date: Sat, 02 Jan 2027 13:45:42 +0000
Message-ID: <610587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610587
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0030)

## [CVE-2026-162675](https://tracker.security.nixos.org/suggestions/by-id/103619) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162675))

**6.0 MEDIUM** | CVSS:4.0/AV:A/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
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
- Modified Attack Vector (MAV): Adjacent (A)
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

**wpa_supplicant 2.12 through 2.12.2 Type Confusion via P2P2 PASN Authentication Frame 1**
wpa_supplicant 2.12 through 2.12.2 built with P2P2 pairing support contains a type confusion vulnerability in p2p_pasn_handle_action_wrapper() and p2p_handle_pasn_auth() in src/p2p/p2p.c. Unauthenticated attackers within radio range can send a PASN Authentication frame 1 lacking GO Negotiation or Invitation Requests, spoofing a peer address, to crash wpa_supplicant.

### References

- https://git.w1.fi/cgit/hostap/tree/src/p2p/p2p.c?h=hostap_2_12_2#n6846 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/p2p/p2p.c?h=hostap_2_12_2#n7249 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=024dfc1a06a14b665dc5cef924d096fb0311b4e6 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=6f3adfd553f0daf69fae742ae7803e0c5e6f95f7 (`patch`)
- [VulnCheck Advisory: wpa_supplicant 2.12 through 2.12.2 Type Confusion via P2P2 PASN Authentication Frame 1](https://www.vulncheck.com/advisories/wpa-supplicant-2.12-through-2.12.2-type-confusion-via-p2p2-pasn-authentication-frame-1) (`third-party-advisory`)

## Affected packages

- `wpa_supplicant` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wpa_supplicant+in%3Atitle))
  - 2.12.2@master
  - 2.12.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610587
