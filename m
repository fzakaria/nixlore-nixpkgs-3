From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net-SNMP snmpd 5.10.pre2 before 5.10.rc2 Missing Authorization via Omitted VACM Module
Date: Thu, 17 Dec 2026 12:35:20 +0000
Message-ID: <603699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603699
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4025)

## [CVE-2026-151973](https://tracker.security.nixos.org/suggestions/by-id/93724) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151973))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**Net-SNMP snmpd 5.10.pre2 before 5.10.rc2 Missing Authorization via Omitted VACM Module**
Net-SNMP snmpd 5.10.pre2 before 5.10.rc2 contains a missing authorization vulnerability where Linux builds lacking netlink/route/addr.h silently drop the mibII VACM access control modules. Unauthenticated remote attackers can send SNMPv1 or SNMPv2c GET and SET requests with any community string to modify NET-SNMP-EXTEND-MIB nsExtendConfigTable and execute commands as the snmpd user.

### References

- [GitHub Security Advisory (GHSA-6wr7-vrc6-9j96)](https://github.com/net-snmp/net-snmp/security/advisories/GHSA-6wr7-vrc6-9j96) (`vendor-advisory`)
- https://github.com/net-snmp/net-snmp/commit/4a8bcc4bc19610d2b7da47bef59592dae821dc0e (`patch`)
- https://github.com/net-snmp/net-snmp/commit/940c53fdf275eada9318ac8b84cbee8f5e6313da (`patch`, `release-notes`)
- https://github.com/net-snmp/net-snmp/commit/c04f639717f7c451c56620b4a308bc93a3f61c4d (`patch`)
- https://github.com/net-snmp/net-snmp/commit/e290b5e449588996ed66b0f93cff697056de0bbe (`patch`)
- https://github.com/net-snmp/net-snmp/commit/f5f32b0387904abfafde8f5e2e2fe1f7d2c82ea9 (`patch`)
- https://github.com/net-snmp/net-snmp/blob/v5.10.rc1/agent/agent_registry.c#L2190-L2215 (`technical-description`)
- https://github.com/net-snmp/net-snmp/blob/v5.10.pre2/agent/mibgroup/default_modules.h#L27-L29 (`technical-description`)
- https://github.com/net-snmp/net-snmp/blob/v5.10.rc1/configure.d/config_modules_agent#L47-L139 (`technical-description`)
- [VulnCheck Advisory: Net-SNMP snmpd 5.10.pre2 before 5.10.rc2 Missing Authorization via Omitted VACM Module](https://www.vulncheck.com/advisories/net-snmp-snmpd-5.10-pre2-before-5.10-rc2-missing-authorization-via-omitted-vacm-module) (`third-party-advisory`)

## Affected packages

- `net-snmp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+net-snmp+in%3Atitle))
  - 5.9.5.2@master
  - 5.9.5.2@release-26.05
  - 5.9.5.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603699
