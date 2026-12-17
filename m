From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd 2.12 through 2.12.2 Heap Out-of-Bounds Write via wpa_verify_key_mic()
Date: Thu, 17 Dec 2026 12:30:34 +0000
Message-ID: <603664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603664
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3990)

## [CVE-2026-151535](https://tracker.security.nixos.org/suggestions/by-id/92939) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151535))

**7.1 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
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
- Modified Attack Vector (MAV): Adjacent (A)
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

**hostapd 2.12 through 2.12.2 Heap Out-of-Bounds Write via wpa_verify_key_mic()**
hostapd 2.12 through 2.12.2 contains a heap out-of-bounds read and write vulnerability in wpa_verify_key_mic() in src/ap/wpa_auth.c that allows unauthenticated attackers to corrupt heap memory via mismatched Key MIC lengths. Attackers within radio range of an OWE access point can handshake with group 19, reassociate with group 21, and send a short EAPOL-Key message 2/4 to corrupt heap state and crash hostapd.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/wpa_auth.c?h=hostap_2_12_2#n2426 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/wpa_auth.c?h=hostap_2_12_2#n2626 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=09891aa1c512215547c5ec5eafa896c486fdb171 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=7da34adc7607970bbf8259c66a9888837b037b34 (`patch`)
- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 Heap Out-of-Bounds Write via wpa_verify_key_mic()](https://www.vulncheck.com/advisories/hostapd-2.12-through-2.12.2-heap-out-of-bounds-write-via-wpa-verify-key-mic) (`third-party-advisory`)

## Affected packages

- `hostapd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hostapd+in%3Atitle))
  - 2.12@master
  - 2.11@release-26.05
  - 2.12@release-26.11

## Affected package maintainers

@oddlama

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603664
