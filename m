From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PowerDNS-Admin before 2026.11.0 Authorization Bypass via Dot-Segment API Zone Path
Date: Thu, 17 Dec 2026 12:36:19 +0000
Message-ID: <603713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603713
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4038)

## [CVE-2026-152629](https://tracker.security.nixos.org/suggestions/by-id/94095) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152629))

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**PowerDNS-Admin before 2026.11.0 Authorization Bypass via Dot-Segment API Zone Path**
PowerDNS-Admin before 2026.11.0 contains an authorization bypass vulnerability in the api_zone_subpath_forward route that allows domain-scoped API key holders to access zones outside their scope. Attackers can append dot-segments after an allowed zone_id to pass the apikey_can_access_domain check while forward_request() collapses the path, letting them read, modify and delete other zones.

### References

- [PowerDNS-Admin v2026.11.0 Release Notes](https://github.com/PowerDNS-Admin/PowerDNS-Admin/releases/tag/v2026.11.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-j62m-wfw8-59qc)](https://github.com/PowerDNS-Admin/PowerDNS-Admin/security/advisories/GHSA-j62m-wfw8-59qc) (`vendor-advisory`)
- https://github.com/PowerDNS-Admin/PowerDNS-Admin/commit/baa0a19730798dfac3dd6c2bdfad8616a80bc17a (`patch`)
- https://github.com/PowerDNS-Admin/PowerDNS-Admin/blob/v2026.08.1/powerdnsadmin/lib/helper.py#L8-L31 (`technical-description`)
- https://github.com/PowerDNS-Admin/PowerDNS-Admin/blob/v2026.08.1/powerdnsadmin/routes/api.py#L1135-L1143 (`technical-description`)
- [VulnCheck Advisory: PowerDNS-Admin before 2026.11.0 Authorization Bypass via Dot-Segment API Zone Path](https://www.vulncheck.com/advisories/powerdns-admin-before-2026.11.0-authorization-bypass-via-dot-segment-api-zone-path) (`third-party-advisory`)

## Affected packages

- `powerdns-admin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+powerdns-admin+in%3Atitle))
  - 2026.11.3@master
  - 0.6.1@release-26.05
  - 2026.08.1@release-26.11

## Affected package maintainers

@Flakebi, @zhaofengli

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603713
