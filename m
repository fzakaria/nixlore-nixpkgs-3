From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teleport 15.0.0 before 19.0.0 Missing Admin Action MFA Check When Reading Auth Connector Secrets
Date: Thu, 17 Dec 2026 12:37:39 +0000
Message-ID: <603724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603724
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4048)

## [CVE-2026-150017](https://tracker.security.nixos.org/suggestions/by-id/94535) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150017))

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:H/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Teleport 15.0.0 before 19.0.0 Missing Admin Action MFA Check When Reading Auth Connector Secrets**
Teleport 15.0.0 before 19.0.0 does not enforce admin action MFA when GitHub, OIDC and SAML auth connectors are read with their secrets. With admin action MFA enabled, Teleport requires a fresh MFA check for sensitive operations such as reading certificate authority secrets, but the connector read endpoints in lib/auth/auth_with_roles.go return connectors including OIDC and GitHub client secrets and SAML signing keys without one. An attacker who holds an administrator's session or credentials, but not the administrator's MFA device, can read these secrets, for example with tctl get --with-secrets.

### References

- https://github.com/gravitational/teleport/pull/67593
- https://github.com/gravitational/teleport/blob/branch/v19/CHANGELOG.md
- https://github.com/gravitational/teleport/commit/c33da95ee3830d9fdd7da45cd773af7c9ab55664

## Affected packages

- `teleport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport+in%3Atitle))
  - 18.10.0@master
  - 18.10.0@release-26.05
  - 18.10.0@release-26.11
- `teleport_17` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport_17+in%3Atitle))
  - 17.7.26@release-26.05
- `teleport_18` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport_18+in%3Atitle))
  - 18.10.0@master
  - 18.10.0@release-26.05
  - 18.10.0@release-26.11

## Affected package maintainers

@arianvp, @andersk, @sigma, @techknowlogick, @justinas, @tomberek, @JuliusFreudenberger

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603724
