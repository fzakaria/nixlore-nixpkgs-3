From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wasmtime before 36.0.24 Denial of Service via Component Self-Instantiation with Resources
Date: Wed, 23 Dec 2026 14:44:08 +0000
Message-ID: <606454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606454
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4106)

## [CVE-2026-156174](https://tracker.security.nixos.org/suggestions/by-id/97739) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156174))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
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
- Modified Attack Requirement (MAT): Present (P)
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

**Wasmtime before 36.0.24 Denial of Service via Component Self-Instantiation with Resources**
Wasmtime before 36.0.24, 37.0.0 before 48.0.11, 49.0.0 before 50.0.4, and 51.0.0 before 51.0.1 copies resource translation state into nested component instantiations, compiling a component exported from a nested instance with an abstract instead of concrete resource type. A malicious component can instantiate that exported component, pass it a resource, and transfer an own handle to trigger an assertion panic that crashes the host.

### References

- [GitHub Security Advisory (GHSA-6gh3-x826-qmwh)](https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-6gh3-x826-qmwh) (`vendor-advisory`)
- [VulnCheck Advisory: Wasmtime before 36.0.24 Denial of Service via Component Self-Instantiation with Resources](https://www.vulncheck.com/advisories/wasmtime-before-36.0.24-denial-of-service-via-component-self-instantiation-with-resources) (`third-party-advisory`)

## Affected packages

- `wasmtime` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime+in%3Atitle))
  - 51.0.1@master
  - 45.0.2@release-26.05
  - 51.0.0@release-26.11
- `wasmtime_36` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime_36+in%3Atitle))
  - 36.0.23@master
  - 36.0.23@release-26.11
- `wasmtime_48` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime_48+in%3Atitle))
  - 48.0.11@master
  - 48.0.10@release-26.11

## Affected package maintainers

@ereslibre, @nekowinston

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606454
