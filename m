From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net-SNMP snmpd 5.10.pre1 before 5.10.rc2 Improper Privilege Management via Writable NET-SNMP-EXTEND-MIB
Date: Thu, 17 Dec 2026 12:31:08 +0000
Message-ID: <603671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603671
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3997)

## [CVE-2026-151974](https://tracker.security.nixos.org/suggestions/by-id/92999) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151974))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Net-SNMP snmpd 5.10.pre1 before 5.10.rc2 Improper Privilege Management via Writable NET-SNMP-EXTEND-MIB**
Net-SNMP snmpd 5.10.pre1 before 5.10.rc2 contains an improper privilege management vulnerability that allows SNMP write users to modify nsExtendConfigTable without the ENABLE_EXTEND_WRITE_ACCESS guard. Attackers with a writable community or SNMPv3 user can create an nsExtendConfigTable row with arbitrary commands, run it, and execute commands as the snmpd process, typically root.

### References

- https://github.com/net-snmp/net-snmp/commit/23e80979c7093762946c79984a048aa0f03be8fc (`patch`, `technical-description`)
- https://github.com/net-snmp/net-snmp/commit/706a7ad40f3c296fef18ebe5b6e4b8c21cc093c4 (`patch`)
- https://github.com/net-snmp/net-snmp/commit/940c53fdf275eada9318ac8b84cbee8f5e6313da (`release-notes`, `patch`)
- https://github.com/net-snmp/net-snmp/blob/v5.10.rc1/agent/mibgroup/agent/extend.c#L156-L163 (`technical-description`)
- https://github.com/net-snmp/net-snmp/blob/v5.10.rc1/agent/mibgroup/agent/extend.c#L787-L788 (`technical-description`)
- [VulnCheck Advisory: Net-SNMP snmpd 5.10.pre1 before 5.10.rc2 Improper Privilege Management via Writable NET-SNMP-EXTEND-MIB](https://www.vulncheck.com/advisories/net-snmp-snmpd-5.10-pre1-before-5.10-rc2-improper-privilege-management-via-writable-net-snmp-extend-mib) (`third-party-advisory`)

## Affected packages

- `net-snmp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+net-snmp+in%3Atitle))
  - 5.9.5.2@master
  - 5.9.5.2@release-26.05
  - 5.9.5.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603671
