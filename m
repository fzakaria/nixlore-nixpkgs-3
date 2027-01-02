From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xsdata before 26.11.1 Code Injection via QName Values and WSDL Constants
Date: Sat, 02 Jan 2027 13:37:03 +0000
Message-ID: <610568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610568
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0014)

## [CVE-2026-162437](https://tracker.security.nixos.org/suggestions/by-id/103452) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162437))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**xsdata before 26.11.1 Code Injection via QName Values and WSDL Constants**
xsdata before 26.11.1 contains a code injection vulnerability in its code generator that fails to escape QName namespace text and WSDL service constants in generated Python string literals. Attackers can supply a crafted XSD or WSDL file with malicious xmlns or soap:address location values to inject Python that executes when the generated package is imported.

### References

- [xsdata v26.11.1 Release Notes](https://github.com/tefra/xsdata/releases/tag/v26.11.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-cx95-gjrm-h7hh)](https://github.com/tefra/xsdata/security/advisories/GHSA-cx95-gjrm-h7hh) (`vendor-advisory`)
- https://github.com/tefra/xsdata/blob/v26.11/xsdata/utils/objects.py#L21-L29 (`technical-description`)
- https://github.com/tefra/xsdata/commit/086329c515fc0bc04607ebf67e27ec4bb8a805f3 (`patch`)
- https://github.com/tefra/xsdata/commit/3b49dc6143d106505a9152e41505100d1688173f (`patch`)
- https://github.com/tefra/xsdata/blob/v26.11/xsdata/formats/dataclass/filters.py#L950-L954 (`technical-description`)
- [VulnCheck Advisory: xsdata before 26.11.1 Code Injection via QName Values and WSDL Constants](https://www.vulncheck.com/advisories/xsdata-before-26.11.1-code-injection-via-qname-values-and-wsdl-constants) (`third-party-advisory`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `python313Packages.xsdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.xsdata+in%3Atitle))
  - 26.10@release-26.11
- `python314Packages.xsdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.xsdata+in%3Atitle))
  - 26.12@master
  - 26.10@release-26.11
- `python315Packages.xsdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python315Packages.xsdata+in%3Atitle))
  - 26.12@master

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610568
