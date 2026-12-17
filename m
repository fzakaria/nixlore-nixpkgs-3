From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Renovate through 45.38.0 Transport Security Downgrade via Untrusted Repository hostRules
Date: Thu, 17 Dec 2026 12:35:50 +0000
Message-ID: <603704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603704
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4030)

## [CVE-2026-147448](https://tracker.security.nixos.org/suggestions/by-id/93919) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-147448))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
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

**Renovate through 45.38.0 Transport Security Downgrade via Untrusted Repository hostRules**
Renovate through 45.38.0 contains a transport security downgrade vulnerability that allows repository configuration authors to weaken TLS for administrator-credentialed hosts by setting untrusted hostRules fields. Attackers can set insecureRegistry or an attacker-controlled httpsCertificateAuthority for the administrator's registry host, letting a network-positioned attacker capture the shared registry credentials sent over HTTP or attacker-validated TLS.

### References

- https://github.com/renovatebot/renovate/blob/45.38.0/lib/util/host-rules.ts#L797-L840 (`technical-description`)
- https://github.com/renovatebot/renovate/blob/45.38.0/lib/util/http/host-rules.ts#L258-L263 (`technical-description`)
- https://github.com/renovatebot/renovate/blob/45.38.0/lib/modules/datasource/docker/common.ts#L365-L371 (`technical-description`)
- [VulnCheck Advisory: Renovate through 45.38.0 Transport Security Downgrade via Untrusted Repository hostRules](https://www.vulncheck.com/advisories/renovate-through-45.38.0-transport-security-downgrade-via-untrusted-repository-hostrules) (`third-party-advisory`)

## Affected packages

- `renovate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+renovate+in%3Atitle))
  - 44.262.1@master
  - 44.79.2@release-26.05
  - 44.247.1@release-26.11

## Affected package maintainers

@natsukium, @NyCodeGHG

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603704
