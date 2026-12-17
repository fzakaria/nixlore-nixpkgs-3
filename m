From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Twenty 1.19.0 through 2.71.2 XSS via javascript: Loopback OAuth Redirect URI
Date: Thu, 17 Dec 2026 12:34:30 +0000
Message-ID: <603688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603688
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4014)

## [CVE-2026-151150](https://tracker.security.nixos.org/suggestions/by-id/93511) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151150))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Twenty 1.19.0 through 2.71.2 XSS via javascript: Loopback OAuth Redirect URI**
Twenty 1.19.0 through 2.71.2 contains a cross-site scripting vulnerability in validateRedirectUri() that allows unauthenticated attackers to run JavaScript by bypassing HTTPS checks for loopback hostnames. Attackers can register an OAuth client with a javascript://localhost redirect URI via POST /oauth/register, executing script in a victim's authenticated session upon consent approval.

### References

- https://github.com/twentyhq/twenty/pull/32964 (`issue-tracking`, `patch`)
- https://github.com/twentyhq/twenty/commit/8207a5f7359f000113d574936eea4ce39935e4df (`patch`)
- [VulnCheck Advisory: Twenty 1.19.0 through 2.71.2 XSS via javascript: Loopback OAuth Redirect URI](https://www.vulncheck.com/advisories/twenty-1.19.0-through-2.71.2-xss-via-javascript-loopback-oauth-redirect-uri) (`third-party-advisory`)
- https://github.com/twentyhq/twenty/blob/twenty/v2.71.2/packages/twenty-front/src/pages/auth/Authorize.tsx#L229-L233 (`technical-description`)
- https://github.com/twentyhq/twenty/blob/twenty/v2.71.2/packages/twenty-server/src/engine/core-modules/auth/utils/validate-redirect-uri.util.ts#L18-L28 (`technical-description`)
- https://github.com/twentyhq/twenty/blob/twenty/v2.71.2/packages/twenty-server/src/engine/core-modules/application/application-oauth/controllers/oauth-registration.controller.ts#L54-L73 (`technical-description`)

## Affected packages

- `twenty` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+twenty+in%3Atitle))
  - 2.65.0@master
  - 2.65.0@release-26.11

## Affected package maintainers

@jfly

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603688
