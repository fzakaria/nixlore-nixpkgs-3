From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant through 2.12.2 Authentication Bypass via EAP-FAST Inner Method Switch
Date: Sat, 02 Jan 2027 13:55:00 +0000
Message-ID: <610625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610625
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0067)

## [CVE-2027-26741](https://tracker.security.nixos.org/suggestions/by-id/104438) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2027-26741))

**6.0 MEDIUM** | CVSS:4.0/AV:A/AC:H/AT:P/PR:N/UI:N/VC:L/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**wpa_supplicant through 2.12.2 Authentication Bypass via EAP-FAST Inner Method Switch**
wpa_supplicant through 2.12.2 contains an authentication bypass vulnerability in the EAP-FAST peer that allows rogue servers to be accepted by switching the inner method to EAP-TNC. Attackers can relay the inner EAP-MSCHAPv2 exchange, start keyless EAP-TNC, and forge the Compound MAC to complete connections and store attacker-issued Tunnel PACs.

### References

- [VulnCheck Advisory: wpa_supplicant through 2.12.2 Authentication Bypass via EAP-FAST Inner Method Switch](https://www.vulncheck.com/advisories/CVE-2027-26741) (`third-party-advisory`)
- https://git.w1.fi/cgit/hostap/tree/src/eap_peer/eap_fast.c?h=hostap_2_12_2#n457 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/eap_peer/eap_fast.c?h=hostap_2_12_2#n1271 (`technical-description`)
- https://git.w1.fi/cgit/hostap/commit/?id=ed5c413091d8949378b855b581d19e4afc7e57f2 (`patch`)

## Affected packages

- `wpa_supplicant` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wpa_supplicant+in%3Atitle))
  - 2.12.2@master
  - 2.12.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610625
