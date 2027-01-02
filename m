From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostGIS before 3.3.11, 3.4.7, 3.5.8, 3.6.5, and 3.7.1 SQL Injection via postgis_topology
Date: Sat, 02 Jan 2027 13:53:50 +0000
Message-ID: <610613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610613
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0055)

## [CVE-2026-163904](https://tracker.security.nixos.org/suggestions/by-id/104285) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163904))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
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
- Modified User Interaction (MUI): Passive (P)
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

**PostGIS before 3.3.11, 3.4.7, 3.5.8, 3.6.5, and 3.7.1 SQL Injection via postgis_topology**
PostGIS before 3.3.11, 3.4.7, 3.5.8, 3.6.5, and 3.7.1 contains a stored sql injection vulnerability in the postgis_topology extension that allows database roles to inject SQL via unescaped topology names. Attackers able to modify topology.topology can store a name containing a double quote, so SQL runs with a superuser's privileges when they call GetNodeByPoint() or similar functions.

### References

- [VulnCheck Advisory: PostGIS before 3.3.11, 3.4.7, 3.5.8, 3.6.5, and 3.7.1 SQL Injection via postgis_topology](https://www.vulncheck.com/advisories/CVE-2026-163904) (`third-party-advisory`)
- https://github.com/postgis/postgis/blob/3.7.0/topology/postgis_topology.c#L1019 (`technical-description`)
- https://github.com/postgis/postgis/blob/3.7.0/topology/postgis_topology.c#L1073 (`technical-description`)
- https://github.com/postgis/postgis/commit/8abeb18b330b465a91f966ba12b41f8ffd02096d (`patch`)
- https://github.com/postgis/postgis/blob/6c2a4916f5ddbd2c4e5cc079778572c9ddfb8630/NEWS#L34-L36 (`release-notes`)

## Affected packages

- `postgresqlPackages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11
- `postgresql15Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11
- `postgresql16Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11
- `postgresql17Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11
- `postgresql18Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11
- `postgresql19Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11

## Affected package maintainers

@imincik, @l0b0, @nh2, @nialov, @willcohen, @sikmir, @autra

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610613
