From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyclibrary before 0.4.3 Code Injection via CParser.eval() Macro Evaluation
Date: Sat, 02 Jan 2027 13:50:20 +0000
Message-ID: <610612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610612
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0054)

## [CVE-2026-163496](https://tracker.security.nixos.org/suggestions/by-id/104233) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163496))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**pyclibrary before 0.4.3 Code Injection via CParser.eval() Macro Evaluation**
pyclibrary before 0.4.3 contains a code injection vulnerability in CParser.eval() that allows attackers to execute Python code by supplying crafted C headers. Attackers can embed malicious expressions in #define macro values, enum values, array sizes, or initializers that are evaluated with eval() to run code as the parsing user.

### References

- https://pypi.org/project/pyclibrary/0.4.3/ (`release-notes`)
- https://github.com/MatthieuDartiailh/pyclibrary/issues/115 (`issue-tracking`)
- https://github.com/MatthieuDartiailh/pyclibrary/blob/0.4.1/pyclibrary/c_parser.py#L1055-L1058 (`technical-description`)
- https://github.com/MatthieuDartiailh/pyclibrary/blob/0.4.1/pyclibrary/c_parser.py#L1677-L1687 (`technical-description`)
- https://github.com/MatthieuDartiailh/pyclibrary/commit/99bcced4a767952fe314f3ddc8f660fbee491ede (`patch`)
- [VulnCheck Advisory: pyclibrary before 0.4.3 Code Injection via CParser.eval() Macro Evaluation](https://www.vulncheck.com/advisories/pyclibrary-before-0.4.3-code-injection-via-cparser-eval-macro-evaluation) (`third-party-advisory`)

## Affected packages

- `python313Packages.pyclibrary` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pyclibrary+in%3Atitle))
  - 0.3.0@release-26.11
- `python314Packages.pyclibrary` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pyclibrary+in%3Atitle))
  - 0.3.0@master
  - 0.3.0@release-26.11
- `python315Packages.pyclibrary` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python315Packages.pyclibrary+in%3Atitle))
  - 0.3.0@master

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610612
