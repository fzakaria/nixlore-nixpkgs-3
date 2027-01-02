From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd: security issues =< 2.12.2
Date: Sat, 02 Jan 2027 12:20:01 +0000
Message-ID: <610524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610524
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0003)

## [CVE-2027-26740](https://tracker.security.nixos.org/suggestions/by-id/104272) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2027-26740))

**5.1 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**hostapd 2.12 through 2.12.2 Stack Buffer Overflow via wpa_auth_8021x_mic()**
hostapd 2.12 through 2.12.2 contains a stack-based buffer overflow vulnerability in wpa_auth_8021x_mic() that lets nearby stations overwrite stack memory when a SHA384-based AKM is used with 802.1X Authentication frames. A station in radio range authenticating to the AP causes hmac_sha384() to write 48 octets into a 32-octet MIC buffer, corrupting stack memory or crashing hostapd.

### References

- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 Stack Buffer Overflow via wpa_auth_8021x_mic()](https://www.vulncheck.com/advisories/CVE-2027-26740) (`third-party-advisory`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n466 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n5648 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/common/wpa_common.c?h=hostap_2_12_2#n1930 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=69217a144ee1b865d692d49e6f735fe8f7be7cc4 (`patch`)

## [CVE-2026-163949](https://tracker.security.nixos.org/suggestions/by-id/104299) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163949))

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

**hostapd 2.10 through 2.12.2 NULL Pointer Dereference via PASN Frame 3 Failure**
hostapd 2.10 through 2.12.2 with PASN and FILS support contains a NULL pointer dereference in pasn_fils_auth_resp() that allows nearby stations to crash the daemon. Attackers holding accepted ERP credentials can send a third PASN Authentication frame with a failure status before the RADIUS Access-Accept arrives, causing denial of service.

### References

- [VulnCheck Advisory: hostapd 2.10 through 2.12.2 NULL Pointer Dereference via PASN Frame 3 Failure](https://www.vulncheck.com/advisories/CVE-2026-163949) (`third-party-advisory`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/sta_info.c?h=hostap_2_12_2#n179 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n3559 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n4224 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=87e1dcf4758200101d959175d08c0cd5ee8cea3a (`patch`)

## [CVE-2026-163947](https://tracker.security.nixos.org/suggestions/by-id/104355) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163947))

**7.6 HIGH** | CVSS:4.0/AV:A/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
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
- Modified Attack Complexity (MAC): Low (L)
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

**hostapd 2.7 through 2.12.2 Authentication Bypass via FILS ERP RADIUS Access-Accept**
hostapd 2.7 through 2.12.2 contains an authentication bypass vulnerability in ieee802_1x_receive_auth() that treats any RADIUS Access-Accept as successful FILS authentication, even when the message is unused. Nearby unauthenticated stations holding an unprocessed EAP-Initiate/Re-auth message can complete FILS authentication with a PMK derived from an empty or stale rMSK and associate without knowing the key.

### References

- [VulnCheck Advisory: hostapd 2.7 through 2.12.2 Authentication Bypass via FILS ERP RADIUS Access-Accept](https://www.vulncheck.com/advisories/CVE-2026-163947) (`third-party-advisory`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_1x.c?h=hostap_2_12_2#n2098 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_1x.c?h=hostap_2_12_2#n2178 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=b9d5997f22746fe7a2069325d101da0ba87cf82d (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=bb86c0879e6b6dcf764c740d88e70024a5f47d35 (`patch`)

## [CVE-2026-163948](https://tracker.security.nixos.org/suggestions/by-id/104482) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163948))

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

**hostapd 2.10 through 2.12.2 Use-After-Free in PASN with FILS EAPOL Handling**
hostapd 2.10 through 2.12.2 built with PASN and FILS support contains a use-after-free vulnerability in ieee802_1x_receive_auth() that allows unauthenticated stations to crash the daemon. Attackers within radio range can start PASN with a FILS AKM and a rejected ERP message, causing ap_free_sta() to free the EAPOL state machine before a registered timeout reuses it.

### References

- [VulnCheck Advisory: hostapd 2.10 through 2.12.2 Use-After-Free in PASN with FILS EAPOL Handling](https://www.vulncheck.com/advisories/CVE-2026-163948) (`third-party-advisory`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n3559 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_1x.c?h=hostap_2_12_2#n2178 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=9416e3f5bfb08cc818d44d1527aaa6e8c9bbf78e (`patch`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/610524
