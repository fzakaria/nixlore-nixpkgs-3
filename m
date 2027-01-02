From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librechat: security issues < 0.9.0
Date: Sat, 02 Jan 2027 13:02:51 +0000
Message-ID: <610540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610540
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0009)

## [CVE-2026-162891](https://tracker.security.nixos.org/suggestions/by-id/103996) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162891))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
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

**LibreChat before 0.9.0 Authentication Bypass via Unverified Social and OpenID Emails**
LibreChat before 0.9.0 contains an authentication bypass vulnerability that allows unauthenticated attackers to sign in as other users by supplying unverified provider emails during Discord or OpenID login. Attackers can set a victim's email unverified on their own Discord or OpenID account to hijack Discord-registered or unbound pre-created OpenID accounts, including administrators, and bypass registration.allowedDomains.

### References

- [LibreChat v0.9.0 Release Notes](https://github.com/LibreChat-AI/LibreChat/releases/tag/v0.9.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-mwcv-vvc2-f95v)](https://github.com/LibreChat-AI/LibreChat/security/advisories/GHSA-mwcv-vvc2-f95v) (`vendor-advisory`)
- https://github.com/LibreChat-AI/LibreChat/commit/a0065b602bd8fda9a10322ca99e68ed2f3f4da97 (`patch`)
- https://github.com/LibreChat-AI/LibreChat/blob/v0.8.9/api/strategies/socialLogin.js#L55-L91 (`technical-description`)
- https://github.com/LibreChat-AI/LibreChat/blob/v0.8.9/api/strategies/discordStrategy.js#L15-L22 (`technical-description`)
- https://github.com/LibreChat-AI/LibreChat/blob/v0.8.9/packages/api/src/auth/openid.ts#L270-L307 (`technical-description`)
- [VulnCheck Advisory: LibreChat before 0.9.0 Authentication Bypass via Unverified Social and OpenID Emails](https://www.vulncheck.com/advisories/librechat-before-0.9.0-authentication-bypass-via-unverified-social-and-openid-emails) (`third-party-advisory`)

## [CVE-2026-162898](https://tracker.security.nixos.org/suggestions/by-id/103971) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162898))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**LibreChat before 0.9.0 SSRF via User-Provided Azure Credentials**
LibreChat before 0.9.0 contains a server-side request forgery vulnerability in initializeOpenAI() that allows authenticated users to redirect requests by supplying an arbitrary azureOpenAIBasePath in a user-provided Azure key. Attackers can bypass validateEndpointURL and SSRF-safe agents to send chat completion requests to internal hosts, leaking administrator endpoints.all.headers secrets and response bodies.

### References

- [LibreChat v0.9.0 Release Notes](https://github.com/LibreChat-AI/LibreChat/releases/tag/v0.9.0) (`release-notes`)
- https://cwasecurity.com/research/librechat-ghsa-wc5j-v3qw-pvjx/ (`technical-description`)
- [GitHub Security Advisory (GHSA-wc5j-v3qw-pvjx)](https://github.com/LibreChat-AI/LibreChat/security/advisories/GHSA-wc5j-v3qw-pvjx) (`vendor-advisory`)
- https://github.com/LibreChat-AI/LibreChat/commit/cedd2fe35d3fbe0f099acbece4b1c3fa46fe29f6 (`patch`)
- [VulnCheck Advisory: LibreChat before 0.9.0 SSRF via User-Provided Azure Credentials](https://www.vulncheck.com/advisories/librechat-before-0.9.0-ssrf-via-user-provided-azure-credentials) (`third-party-advisory`)
- https://github.com/LibreChat-AI/LibreChat/blob/v0.8.9/packages/api/src/endpoints/openai/initialize.ts#L151-L158 (`technical-description`)

## Affected packages

- `librechat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librechat+in%3Atitle))
  - 0.8.9@master
  - 0.8.8@release-26.11

## Affected package maintainers

@gepbird, @niklaskorz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610540
