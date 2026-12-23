From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vyper through 0.5.0b2 Gas Griefing via Bounded ABI Decode Offset Check Order
Date: Wed, 23 Dec 2026 14:44:01 +0000
Message-ID: <606452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606452
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4104)

## [CVE-2026-156154](https://tracker.security.nixos.org/suggestions/by-id/97698) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156154))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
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
- Modified Attack Complexity (MAC): High (H)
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

**Vyper through 0.5.0b2 Gas Griefing via Bounded ABI Decode Offset Check Order**
Vyper through 0.5.0b2 contains a gas griefing vulnerability that allows malicious callees to bypass explicit gas caps because bounded ABI decoding loads dynamic offsets before bounds checks. Attackers can return a small payload with a huge offset word to trigger caller memory expansion, burning remaining gas and aborting outer transactions with OutOfGas.

### References

- [GitHub Security Advisory (GHSA-mjxq-g4r3-cvjf)](https://github.com/vyperlang/vyper/security/advisories/GHSA-mjxq-g4r3-cvjf) (`vendor-advisory`)
- [VulnCheck Advisory: Vyper through 0.5.0b2 Gas Griefing via Bounded ABI Decode Offset Check Order](https://www.vulncheck.com/advisories/vyper-through-0.5-0b2-gas-griefing-via-bounded-abi-decode-offset-check-order) (`third-party-advisory`)

## Affected packages

- `vyper` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vyper+in%3Atitle))
  - 0.4.3@master
  - 0.4.3@release-26.05
  - 0.4.3@release-26.11
- `python313Packages.vyper` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vyper+in%3Atitle))
  - 0.4.3@master
  - 0.4.3@release-26.05
  - 0.4.3@release-26.11
- `python314Packages.vyper` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.vyper+in%3Atitle))
  - 0.4.3@master
  - 0.4.3@release-26.05
  - 0.4.3@release-26.11

## Affected package maintainers

@siraben

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606452
