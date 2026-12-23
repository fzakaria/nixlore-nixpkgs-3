From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd: security issues =< 2.12.2
Date: Wed, 23 Dec 2026 11:34:26 +0000
Message-ID: <606369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606369
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4089)

## [CVE-2026-156773](https://tracker.security.nixos.org/suggestions/by-id/98316) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156773))

**7.0 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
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

**hostapd 2.12 through 2.12.2 Use-After-Free via hostapd_link_reconf_resp_tx_status()**
hostapd 2.12 through 2.12.2 built with CONFIG_IEEE80211BE contains a use-after-free vulnerability in hostapd_link_reconf_resp_tx_status() that lets nearby non-AP MLDs crash an AP MLD. Attackers can leave a link marked valid without a STA entry, then send a second Link Reconfiguration Request deleting that link, terminating hostapd for all clients.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11_eht.c?h=hostap_2_12_2#n1700 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=5dd714d8473978efeb6c8ab80fdef4738455527e (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=87eb5ef2bcd6c88d5fed91994082f8aa0103d29b (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=cc14fc7760303d7caec8702f78fadfde125a94ae (`patch`)
- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 Use-After-Free via hostapd_link_reconf_resp_tx_status()](https://www.vulncheck.com/advisories/hostapd-2.12-through-2.12.2-use-after-free-via-hostapd-link-reconf-resp-tx-status) (`third-party-advisory`)

## [CVE-2026-156776](https://tracker.security.nixos.org/suggestions/by-id/98517) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156776))

**7.0 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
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

**hostapd through 2.12.2 Use-After-Free via sm_AUTH_PAE_AUTHENTICATED_Enter() in EAPOL Authenticator**
hostapd through 2.12.2 built with CONFIG_IEEE80211BE as an AP MLD with IEEE 802.1X AKM contains a use-after-free vulnerability in sm_AUTH_PAE_AUTHENTICATED_Enter() in src/eapol_auth/eapol_auth_sm.c. Authenticated stations completing EAP on one link and reconnecting to another link with opportunistic key caching can trigger writes to the freed EAPOL state machine, corrupting heap memory and terminating hostapd.

### References

- https://git.w1.fi/cgit/hostap/commit/?id=c1e546930e1501bbe868929c26f3c3161e8ea64c (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=d625c631cabee35eb9ecf7104722fd53ff60d9f8 (`patch`)
- https://git.w1.fi/cgit/hostap/tree/src/eapol_auth/eapol_auth_sm.c?h=hostap_2_12_2#n315 (`technical-description`)
- [VulnCheck Advisory: hostapd through 2.12.2 Use-After-Free via sm_AUTH_PAE_AUTHENTICATED_Enter() in EAPOL Authenticator](https://www.vulncheck.com/advisories/hostapd-through-2.12.2-use-after-free-via-sm-auth-pae-authenticated-enter-in-eapol-authenticator) (`third-party-advisory`)

## [CVE-2026-156771](https://tracker.security.nixos.org/suggestions/by-id/98681) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156771))

**5.3 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**hostapd 2.12 through 2.12.2 EAPOL-Key MIC Verification Bypass via FT-SAE-EXT-KEY**
hostapd 2.12 through 2.12.2 with Fast BSS Transition and FT-SAE-EXT-KEY contains an improper integrity check vulnerability because wpa_pmk_r1_to_ptk() omits the PTK hash algorithm, causing a zero-length Key MIC. Unauthenticated attackers within radio range can send unencrypted EAPOL-Key frames spoofing an FT client's MAC address to disconnect the STA, force GTK rekeying, or trigger TKIP countermeasures.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/wpa_auth.c?h=hostap_2_12_2#n2426 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/common/wpa_common.c?h=hostap_2_12_2#n2698 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=63f2e8e935fa7a74178d8fdda7f99013e7af6c84 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=d3f1f292c8f85a715b18344ae09406714e626855 (`patch`)
- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 EAPOL-Key MIC Verification Bypass via FT-SAE-EXT-KEY](https://www.vulncheck.com/advisories/hostapd-2.12-through-2.12.2-eapol-key-mic-verification-bypass-via-ft-sae-ext-key) (`third-party-advisory`)

## [CVE-2026-156775](https://tracker.security.nixos.org/suggestions/by-id/98251) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156775))

**5.3 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**hostapd 2.12 through 2.12.2 SA Query Bypass via Unprotected FT Reassociation Request**
hostapd 2.12 through 2.12.2 contains an insufficient verification of data authenticity vulnerability in check_sa_query() that skips SA Query when sta->auth_alg is WLAN_AUTH_FT. Unauthenticated attackers in radio range can send an empty FT Authentication frame then a spoofed unprotected Reassociation Request to free the STA's RSN state, excluding it from group rekeying or disconnecting it.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n4737 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n5457 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=726f1cb95dcb50b33a3893bc8451bfdd482b513b (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=8254a37a0162a2d09ad65c2f4efeeead601f0f37 (`patch`)
- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 SA Query Bypass via Unprotected FT Reassociation Request](https://www.vulncheck.com/advisories/hostapd-2.12-through-2.12.2-sa-query-bypass-via-unprotected-ft-reassociation-request) (`third-party-advisory`)

## [CVE-2026-156770](https://tracker.security.nixos.org/suggestions/by-id/98566) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156770))

**7.1 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**hostapd 2.12 through 2.12.2 Missing Authorization via AP MLD Link Reconfiguration Request**
hostapd 2.12 through 2.12.2 contains a missing authorization vulnerability in hostapd_handle_link_reconf_req() that allows unauthenticated associated stations to request AP MLD link additions. Attackers in radio range can send Link Reconfiguration Request frames to crash hostapd via a NULL state machine or obtain the group temporal key before the 4-way handshake.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11_eht.c?h=hostap_2_12_2#n1859 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11_eht.c?h=hostap_2_12_2#n2677 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=9bfffbeb82af2637f0c55a16f5cbdf3d084c0545 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=f13d98a46592040c17256d5757dc69c4adcbf318 (`patch`)
- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 Missing Authorization via AP MLD Link Reconfiguration Request](https://www.vulncheck.com/advisories/hostapd-2.12-through-2.12.2-missing-authorization-via-ap-mld-link-reconfiguration-request) (`third-party-advisory`)

## [CVE-2026-156772](https://tracker.security.nixos.org/suggestions/by-id/98596) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156772))

**5.3 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**hostapd 2.10 through 2.12.2 Denial of Service via Replayed FT Authentication Frame**
hostapd 2.10 through 2.12.2 contains an insufficient verification of data authenticity vulnerability in handle_auth() in src/ap/ieee802_11.c that allows unauthenticated attackers to disconnect PMF-protected stations by replaying FT Authentication frames. Attackers within radio range can replay an earlier unprotected FT Authentication frame, causing hostapd to store new nonces and a new PTK in the existing association state, disconnecting the station despite PMF.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/ieee802_11.c?h=hostap_2_12_2#n4737 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=0534091c8e3d00435951189e4215b494ba10be75 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=2c5e9972e17c7c975a322e8220d34b2047ae10a6 (`patch`)
- [VulnCheck Advisory: hostapd 2.10 through 2.12.2 Denial of Service via Replayed FT Authentication Frame](https://www.vulncheck.com/advisories/hostapd-2.10-through-2.12.2-denial-of-service-via-replayed-ft-authentication-frame) (`third-party-advisory`)

## [CVE-2026-156774](https://tracker.security.nixos.org/suggestions/by-id/98334) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156774))

**5.3 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**hostapd 2.12 through 2.12.2 Group Key Replacement via ap_sta_bind_vlan()**
hostapd 2.12 through 2.12.2 contains an improper input validation vulnerability in ap_sta_bind_vlan() that binds same-MAC STA entries on partner links without verifying non-AP MLD status. Unauthenticated attackers in radio range can authenticate without a Multi-Link element, then associate with a Per-STA Profile to force new GTK, IGTK and BIGTK installation, blocking group-addressed frames until rekey.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/sta_info.c?h=hostap_2_12_2#n1550 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=cae0e111677123c66644643bcc3dd3ae7850d0a9 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=dd843295459af100168309af46bfda6646f568fe (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=f47c4864958cd995e33724b3017a963b0945e0d1 (`patch`)
- [VulnCheck Advisory: hostapd 2.12 through 2.12.2 Group Key Replacement via ap_sta_bind_vlan()](https://www.vulncheck.com/advisories/hostapd-2.12-through-2.12.2-group-key-replacement-via-ap-sta-bind-vlan) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606369
