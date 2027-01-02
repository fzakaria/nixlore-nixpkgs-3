From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fosrl-pangolin: security issues < 1.28.0
Date: Sat, 02 Jan 2027 13:44:08 +0000
Message-ID: <610574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610574
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0017)

## [CVE-2026-152628](https://tracker.security.nixos.org/suggestions/by-id/94755) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152628))

**8.4 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:L/VA:N/SC:H/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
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

**Pangolin before 1.27.2 SSRF via Local Site Targets Exposing Internal API**
Pangolin before 1.27.2 contains a server-side request forgery vulnerability that allows organization administrators to expose internal listeners through Traefik by creating local sites. Attackers can create an organization, target internal ports to reach the unauthenticated traefik-config route, and steal other organizations' routing data and AI gateway trust tokens.

### References

- [pangolin 1.27.2 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.27.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-jrw8-9wwj-v598)](https://github.com/fosrl/pangolin/security/advisories/GHSA-jrw8-9wwj-v598) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/blob/1.27.1/server/routers/internal.ts#L26 (`technical-description`)
- https://github.com/fosrl/pangolin/commit/8419370e5b60e48ccacfe5d91c56394361f6b1fe (`patch`)
- https://github.com/fosrl/pangolin/commit/98e4824b18ae6295f666ee29b649490dfb5c2e18 (`patch`)
- https://github.com/fosrl/pangolin/blob/1.27.1/server/routers/site/createSite.ts#L29-L53 (`technical-description`)
- [VulnCheck Advisory: Pangolin before 1.27.2 SSRF via Local Site Targets Exposing Internal API](https://www.vulncheck.com/advisories/pangolin-before-1.27.2-ssrf-via-local-site-targets-exposing-internal-api) (`third-party-advisory`)

## [CVE-2026-155668](https://tracker.security.nixos.org/suggestions/by-id/97003) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155668))

**8.4 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:H/SC:N/SI:L/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**Pangolin 1.25.0-rc.0 before 1.27.2 Incorrect Authorization via Redirect Hostname**
Pangolin 1.25.0-rc.0 before 1.27.2 contains an incorrect authorization vulnerability in createRedirect and updateRedirect that allows organization admins to claim hostnames belonging to other organizations or the dashboard. Attackers administering any organization can create a redirect on the shared wildcard domain, which is evaluated before resource authentication, to send victims' visitors to attacker-controlled URLs.

### References

- [Pangolin 1.27.2 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.27.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-8545-x36p-gq22)](https://github.com/fosrl/pangolin/security/advisories/GHSA-8545-x36p-gq22) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/commit/6497e6d8cf2ce456dde2486ceb1d26c704b423b6 (`patch`)
- https://github.com/fosrl/pangolin/blob/1.27.1/server/routers/badger/verifySession.ts#L218-L236 (`technical-description`)
- https://github.com/fosrl/pangolin/blob/1.27.1/server/routers/redirect/createRedirect.ts#L165-L191 (`technical-description`)
- [VulnCheck Advisory: Pangolin 1.25.0-rc.0 before 1.27.2 Incorrect Authorization via Redirect Hostname](https://www.vulncheck.com/advisories/pangolin-1.25.0-rc.0-before-1.27.2-incorrect-authorization-via-redirect-hostname) (`third-party-advisory`)

## [CVE-2026-151147](https://tracker.security.nixos.org/suggestions/by-id/93217) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151147))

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

**Pangolin 1.25.0-rc.0 before 1.28.0 ReDoS via Redirect matchPath**
Pangolin 1.25.0-rc.0 before 1.28.0 contains an inefficient regular expression complexity vulnerability in matchesPath() that compiles redirect regex matchPath values without backtracking guards. Attackers with createRedirect or updateRedirect privileges can store nested-quantifier patterns and send unauthenticated crafted paths to block the Node.js event loop, stalling request verification for all organizations.

### References

- [pangolin 1.28.0 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.28.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-q435-g5g9-3j59)](https://github.com/fosrl/pangolin/security/advisories/GHSA-q435-g5g9-3j59) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/commit/665935a072f06c0c65c268c4572abea83c37fffc (`patch`)
- https://github.com/fosrl/pangolin/blob/1.27.2/server/lib/traefik/rule.ts#L120-L131 (`technical-description`)
- https://github.com/fosrl/pangolin/blob/1.27.2/server/routers/badger/verifySession.ts#L218-L222 (`technical-description`)
- https://github.com/fosrl/pangolin/blob/1.27.2/server/routers/badger/verifySession.ts#L1117-L1135 (`technical-description`)
- [VulnCheck Advisory: Pangolin 1.25.0-rc.0 before 1.28.0 ReDoS via Redirect matchPath](https://www.vulncheck.com/advisories/pangolin-1.25.0-rc.0-before-1.28.0-redos-via-redirect-matchpath) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/610574
