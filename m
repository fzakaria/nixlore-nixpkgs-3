From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd 2.7 through 2.12.2 Authentication Bypass via Spoofed SAE Commit and FT-SAE
Date: Sat, 02 Jan 2027 13:45:15 +0000
Message-ID: <610580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610580
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0023)

## [CVE-2026-162448](https://tracker.security.nixos.org/suggestions/by-id/103412) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162448))

**7.6 HIGH** | CVSS:4.0/AV:A/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**hostapd 2.7 through 2.12.2 Authentication Bypass via Spoofed SAE Commit and FT-SAE**
hostapd 2.7 through 2.12.2 with Fast BSS Transition and FT-SAE contains an authentication bypass vulnerability because (Re)Association processing in src/ap/ieee802_11.c checks only the WLAN_STA_AUTH flag. Attackers in radio range can send a spoofed SAE Commit that clears the PMK, then associate with FT-SAE using keys derived from an all-zero XXKey to impersonate the station.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/wpa_auth.c?h=hostap_2_12_2#n2899 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n7392 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/wpa_auth_glue.c?h=hostap_2_12_2#n494 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=2ce5ce3a3bffc5c212ef44d98e959ea8248d41b5 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=34c38be505e21df97503126f757ee1b19ce77d97 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=fda1972f8d4222ae125204c6d73c54c253e1c56c (`patch`)
- [VulnCheck Advisory: hostapd 2.7 through 2.12.2 Authentication Bypass via Spoofed SAE Commit and FT-SAE](https://www.vulncheck.com/advisories/hostapd-2.7-through-2.12.2-authentication-bypass-via-spoofed-sae-commit-and-ft-sae) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/610580
