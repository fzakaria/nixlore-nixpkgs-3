From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DoltHub dolt remotesrv http.go ServeHTTP path traversal
Date: Thu, 17 Dec 2026 12:34:16 +0000
Message-ID: <603684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603684
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4010)

## [CVE-2026-150802](https://tracker.security.nixos.org/suggestions/by-id/93490) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150802))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**DoltHub dolt remotesrv http.go ServeHTTP path traversal**
A vulnerability was found in DoltHub dolt up to 2.4.2. The affected element is the function ServeHTTP of the file go/libraries/doltcore/remotesrv/http.go of the component remotesrv. Performing a manipulation results in path traversal. Remote exploitation of the attack is possible. The exploit has been made public and could be used. Upgrading to version 2.5.0 is sufficient to fix this issue. The patch is named 02e7ca4b840f47e74ab27af7c75fa75c75e70c04. It is recommended to upgrade the affected component.

### References

- [VDB-457156 | DoltHub dolt remotesrv http.go ServeHTTP path traversal](https://vuldb.com/vuln/457156) (`vdb-entry`, `technical-description`)
- https://github.com/dolthub/dolt/ (`product`)
- [Submit #1122354 | dolthub dolt v2.4.2 Path Traversal](https://vuldb.com/submit/1122354) (`third-party-advisory`)
- [VDB-457156 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/457156/cti) (`permissions-required`, `signature`)
- [CVE-2026-150802 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-150802) (`third-party-advisory`)
- https://github.com/dolthub/dolt/pull/12091 (`patch`, `issue-tracking`)
- https://github.com/dolthub/dolt/issues/12089 (`exploit`, `issue-tracking`)
- https://github.com/dolthub/dolt/releases/tag/v2.5.0 (`patch`)
- https://github.com/dolthub/dolt/commit/02e7ca4b840f47e74ab27af7c75fa75c75e70c04 (`patch`)

## Affected packages

- `dolt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dolt+in%3Atitle))
  - 2.8.3@master
  - 1.86.6@release-26.05
  - 2.5.0@release-26.11

## Affected package maintainers

@MiniHarinn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603684
