From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 3cky mbusd TTY response parser conn.c conn_loop out-of-bounds
Date: Sat, 02 Jan 2027 13:45:30 +0000
Message-ID: <610584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610584
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0027)

## [CVE-2026-162047](https://tracker.security.nixos.org/suggestions/by-id/103531) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162047))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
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

**3cky mbusd TTY response parser conn.c conn_loop out-of-bounds**
A vulnerability was found in 3cky mbusd up to 0.5.3. Affected is the function conn_loop of the file src/conn.c of the component TTY response parser. The manipulation results in out-of-bounds read. The attack can be executed remotely. The exploit has been made public and could be used. Upgrading to version 0.5.4 is able to address this issue. The patch is identified as 76109477ae6e9e975d82a799a6138b15f004af50. Upgrading the affected component is recommended.

### References

- [VDB-467137 | 3cky mbusd TTY response parser conn.c conn_loop out-of-bounds](https://vuldb.com/vuln/467137) (`vdb-entry`, `technical-description`)
- https://github.com/3cky/mbusd/ (`product`)
- [Submit #1137126 | github opensource project(https://github.com/3cky/mbusd) mbusd 0.5.3(latest) Out-of-Bounds Read](https://vuldb.com/submit/1137126) (`third-party-advisory`)
- [VDB-467137 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/467137/cti) (`permissions-required`, `signature`)
- [CVE-2026-162047 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-162047) (`third-party-advisory`)
- https://github.com/3cky/mbusd/releases/tag/v0.5.4 (`patch`)
- https://gist.github.com/sparkEchooo/449f05eb8c81b687dbcd7d3215d66ac4 (`exploit`)
- https://github.com/3cky/mbusd/commit/76109477ae6e9e975d82a799a6138b15f004af50 (`patch`)

## Affected packages

- `mbusd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mbusd+in%3Atitle))
  - 0.5.4@master
  - 0.5.3@release-26.11

## Affected package maintainers

@sikmir

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610584
