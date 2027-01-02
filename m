From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OfficeCLI before 1.0.169 SSRF Guard Bypass via IPv4-Embedding IPv6 Addresses
Date: Sat, 02 Jan 2027 13:54:38 +0000
Message-ID: <610621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610621
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0063)

## [CVE-2026-163771](https://tracker.security.nixos.org/suggestions/by-id/104373) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163771))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**OfficeCLI before 1.0.169 SSRF Guard Bypass via IPv4-Embedding IPv6 Addresses**
OfficeCLI before 1.0.169 contains a server-side request forgery vulnerability in SsrfGuard.IsPublicAddress() that allows attackers to bypass the guard using IPv4-embedding IPv6 addresses. Attackers can supply NAT64, 6to4 or IPv4-compatible addresses in the picture, data, media or model3d properties to reach internal IPv4 hosts and embed responses in output documents.

### References

- [VulnCheck Advisory: OfficeCLI before 1.0.169 SSRF Guard Bypass via IPv4-Embedding IPv6 Addresses](https://www.vulncheck.com/advisories/CVE-2026-163771) (`third-party-advisory`)
- [OfficeCLI v1.0.169 Release Notes](https://github.com/iOfficeAI/OfficeCLI/releases/tag/v1.0.169) (`release-notes`)
- https://github.com/iOfficeAI/OfficeCLI/commit/970426a521c15221b04bb15ae2a36e938d479962 (`patch`)
- https://github.com/iOfficeAI/OfficeCLI/blob/v1.0.168/src/officecli/Core/SsrfGuard.cs#L110-L139 (`technical-description`)

## Affected packages

- `officecli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+officecli+in%3Atitle))
  - 1.0.165@master
  - 1.0.160@release-26.11

## Affected package maintainers

@qrzbing

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610621
