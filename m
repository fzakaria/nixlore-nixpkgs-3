From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tornado: security issues < 6.6.2
Date: Wed, 23 Dec 2026 14:34:30 +0000
Message-ID: <606440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606440
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4096)

## [CVE-2026-156150](https://tracker.security.nixos.org/suggestions/by-id/97695) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156150))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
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

**Tornado before 6.6.2 Request Body Disclosure via SimpleAsyncHTTPClient Redirects**
Tornado before 6.6.2 contains an information disclosure vulnerability in SimpleAsyncHTTPClient that resends a streamed body_producer body, unframed, when a redirect changes the method to GET. Attackers controlling a 303, 301, or 302 redirect Location can read the request body or have lenient servers parse it as a smuggled pipelined request.

### References

- [GitHub Security Advisory (GHSA-hgp3-38vh-pv72)](https://github.com/tornadoweb/tornado/security/advisories/GHSA-hgp3-38vh-pv72) (`vendor-advisory`)
- [VulnCheck Advisory: Tornado before 6.6.2 Request Body Disclosure via SimpleAsyncHTTPClient Redirects](https://www.vulncheck.com/advisories/tornado-before-6.6.2-request-body-disclosure-via-simpleasynchttpclient-redirects) (`third-party-advisory`)

## [CVE-2026-156149](https://tracker.security.nixos.org/suggestions/by-id/97620) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156149))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**Tornado from 1.2.0 before 6.6.2 Denial of Service via linkify Regular Expression**
Tornado from 1.2.0 before 6.6.2 contains a denial of service vulnerability in tornado.escape.linkify that allows remote attackers to block the event loop by supplying long runs of hyphenated words. Attackers can submit untrusted text that applications pass to linkify, triggering quadratic regex backtracking in the protocol pattern and stalling all request processing for minutes.

### References

- [GitHub Security Advisory (GHSA-f7gj-7hhr-3588)](https://github.com/tornadoweb/tornado/security/advisories/GHSA-f7gj-7hhr-3588) (`vendor-advisory`)
- [VulnCheck Advisory: Tornado from 1.2.0 before 6.6.2 Denial of Service via linkify Regular Expression](https://www.vulncheck.com/advisories/tornado-from-1.2.0-before-6.6.2-denial-of-service-via-linkify-regular-expression) (`third-party-advisory`)

## [CVE-2026-156148](https://tracker.security.nixos.org/suggestions/by-id/97412) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156148))

**7.6 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**Tornado before 6.6.2 OAuth 1.0a Login Hijacking via Relative callback_uri**
Tornado before 6.6.2 contains an authentication bypass vulnerability in OAuthMixin.authorize_redirect and TwitterMixin.authenticate_redirect that builds relative callback_uri values from the request Host header. Attackers can start a login with a forged Host header, trick a victim into approving the token, and receive the verifier to log in as the victim.

### References

- [GitHub Security Advisory (GHSA-qg25-9j46-q7p4)](https://github.com/tornadoweb/tornado/security/advisories/GHSA-qg25-9j46-q7p4) (`vendor-advisory`)
- [VulnCheck Advisory: Tornado before 6.6.2 OAuth 1.0a Login Hijacking via Relative callback_uri](https://www.vulncheck.com/advisories/tornado-before-6.6.2-oauth-1-0a-login-hijacking-via-relative-callback-uri) (`third-party-advisory`)

## Affected packages

- `python313Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tornado+in%3Atitle))
  - 6.5.8@master
  - 6.5.7@release-26.05
  - 6.5.8@release-26.11
- `python314Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tornado+in%3Atitle))
  - 6.5.8@master
  - 6.5.7@release-26.05
  - 6.5.8@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606440
