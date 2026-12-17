From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: venomous-maker Grav before 1.19.3 Denial of Service via Uncontrolled Recursion in Parsers
Date: Thu, 17 Dec 2026 12:38:31 +0000
Message-ID: <603733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603733
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4057)

## [CVE-2026-154202](https://tracker.security.nixos.org/suggestions/by-id/95004) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154202))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**venomous-maker Grav before 1.19.3 Denial of Service via Uncontrolled Recursion in Parsers**
venomous-maker Grav before 1.19.3 contains an uncontrolled recursion vulnerability in XmlParser.element(), YamlParser.flow() and TomlParser.value() that recurse without depth limits. Attackers can submit deeply nested XML, YAML or TOML documents to exhaust the stack and terminate the entire HttpServer process.

### References

- https://github.com/venomous-maker/Grav/issues/2 (`exploit`, `issue-tracking`)
- [Grav v1.19.3 Release Notes](https://github.com/venomous-maker/Grav/releases/tag/v1.19.3) (`release-notes`)
- https://github.com/venomous-maker/Grav/blob/v1.19.2/lib/data/xml.grav#L190-L244 (`technical-description`)
- https://github.com/venomous-maker/Grav/blob/v1.19.2/lib/data/toml.grav#L220-L260 (`technical-description`)
- https://github.com/venomous-maker/Grav/commit/4d08baa0e3d62f4499c9abef71434a904e1ce9a6 (`patch`)
- [VulnCheck Advisory: venomous-maker Grav before 1.19.3 Denial of Service via Uncontrolled Recursion in Parsers](https://www.vulncheck.com/advisories/venomous-maker-grav-before-1.19.3-denial-of-service-via-uncontrolled-recursion-in-parsers) (`third-party-advisory`)

## Affected packages

- `grav` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grav+in%3Atitle))
  - 1.7.53.5@master
  - 1.7.53.5@release-26.05
  - 1.7.53.5@release-26.11

## Affected package maintainers

@rycee

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603733
