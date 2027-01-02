From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fosrl-pangolin: security issues < 1.29.0
Date: Sat, 02 Jan 2027 13:43:17 +0000
Message-ID: <610573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610573
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0016)

## [CVE-2026-162460](https://tracker.security.nixos.org/suggestions/by-id/103306) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162460))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Pangolin 1.21.1 before 1.29.0 Cross-Organization Information Disclosure via Status History Endpoints**
Pangolin 1.21.1 before 1.29.0 contains an authorization bypass vulnerability in getBatchedStatusHistory() that allows authenticated users to read other organizations' status history by supplying foreign entity IDs. Attackers can pass sequential siteIds, resourceIds or healthCheckIds to the site, resource and health-check status-history endpoints to expose outage windows, uptime percentages and enumerate existing IDs.

### References

- [pangolin 1.29.0 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.29.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-35r6-32wj-j7jm)](https://github.com/fosrl/pangolin/security/advisories/GHSA-35r6-32wj-j7jm) (`vendor-advisory`, `exploit`)
- https://github.com/fosrl/pangolin/commit/dac96a29374a1033ff0c0b23f8c9242c5933084a (`patch`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/lib/statusHistory.ts#L339-L360 (`technical-description`)
- [VulnCheck Advisory: Pangolin 1.21.1 before 1.29.0 Cross-Organization Information Disclosure via Status History Endpoints](https://www.vulncheck.com/advisories/pangolin-1.21.1-before-1.29.0-cross-organization-information-disclosure-via-status-history-endpoints) (`third-party-advisory`)

## [CVE-2026-162461](https://tracker.security.nixos.org/suggestions/by-id/103320) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162461))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**Pangolin 1.10.0 before 1.29.0 Denial of Service via Docker Label Parsing**
Pangolin 1.10.0 before 1.29.0 contains an uncontrolled resource allocation vulnerability in setNestedProperty() that allows authenticated users to exhaust server resources via unbounded array indexes in Docker labels. Attackers who register a Newt site can send a newt/socket/containers websocket message with a huge targets index to block the event loop, causing denial of service for every organization.

### References

- [pangolin 1.29.0 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.29.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-mccc-mm6f-2449)](https://github.com/fosrl/pangolin/security/advisories/GHSA-mccc-mm6f-2449) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/commit/c23b6ff20ba64decbe7d405d3ccafba54791eaad (`patch`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/lib/blueprints/parseDotNotation.ts#L40-L75 (`technical-description`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/lib/blueprints/parseDockerContainers.ts#L151-L164 (`technical-description`)
- [VulnCheck Advisory: Pangolin 1.10.0 before 1.29.0 Denial of Service via Docker Label Parsing](https://www.vulncheck.com/advisories/pangolin-1.10.0-before-1.29.0-denial-of-service-via-docker-label-parsing) (`third-party-advisory`)

## [CVE-2026-162435](https://tracker.security.nixos.org/suggestions/by-id/103602) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162435))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:H/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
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

**Pangolin before 1.29.0 Authentication Bypass via ..; Path Segments in Rules**
Pangolin before 1.29.0 contains an authentication bypass vulnerability in isPathAllowed() path rule matching that allows unauthenticated attackers to evade resource authentication by using ..; path segments. Attackers can request paths like /public/..;/admin/ that match a Bypass Auth rule while servlet containers such as Tomcat route them to protected backend resources.

### References

- [pangolin 1.29.0 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.29.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-8w2p-g68x-r9xv)](https://github.com/fosrl/pangolin/security/advisories/GHSA-8w2p-g68x-r9xv) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/lib/pathMatch.ts#L47-L72 (`technical-description`)
- https://github.com/fosrl/pangolin/commit/146322ff11e34f4c32f6b5f9c516fdd93b253f4e (`patch`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/routers/badger/verifySession.ts#L1689-L1694 (`technical-description`)
- [VulnCheck Advisory: Pangolin before 1.29.0 Authentication Bypass via ..; Path Segments in Rules](https://www.vulncheck.com/advisories/pangolin-before-1.29.0-authentication-bypass-via-path-segments-in-rules) (`third-party-advisory`)

## [CVE-2026-162886](https://tracker.security.nixos.org/suggestions/by-id/103771) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162886))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Pangolin 1.28.0 before 1.29.0 Cross-Organization Information Disclosure via login-claims Endpoint**
Pangolin 1.28.0 before 1.29.0 contains an authorization bypass vulnerability that allows authenticated users to read other organizations' user data via the login-claims endpoint. Attackers can create their own organization, become its admin, and request another organization's userId to read identity provider details and stored OIDC login claims.

### References

- [pangolin 1.29.0 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.29.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-c2gw-3c3w-9v2c)](https://github.com/fosrl/pangolin/security/advisories/GHSA-c2gw-3c3w-9v2c) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/commit/f6e48a827014509006a74e3cee767d9e62491ee2 (`patch`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/middlewares/verifyUserAccess.ts#L27-L49 (`technical-description`)
- https://github.com/fosrl/pangolin/blob/1.28.3/server/routers/user/getOrgUserLoginClaims.ts#L56-L76 (`technical-description`)
- [VulnCheck Advisory: Pangolin 1.28.0 before 1.29.0 Cross-Organization Information Disclosure via login-claims Endpoint](https://www.vulncheck.com/advisories/pangolin-1.28.0-before-1.29.0-cross-organization-information-disclosure-via-login-claims-endpoint) (`third-party-advisory`)

## Affected packages

- `fosrl-pangolin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fosrl-pangolin+in%3Atitle))
  - 1.28.3@master
  - 1.27.1@release-26.11

## Affected package maintainers

@water-sucks, @jackrosenberg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610573
