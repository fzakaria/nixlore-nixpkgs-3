From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BookOrbit before 3.14.0 SSRF via Book Dock Cover URL
Date: Sat, 02 Jan 2027 14:02:47 +0000
Message-ID: <610633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610633
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0073)

## [CVE-2026-160865](https://tracker.security.nixos.org/suggestions/by-id/102253) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160865))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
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

**BookOrbit before 3.14.0 SSRF via Book Dock Cover URL**
BookOrbit before 3.14.0 contains a server-side request forgery vulnerability in MetadataService.fetchCoverBytes() that allows authenticated users to reach internal services via staged Book Dock cover URLs. Attackers with Book Dock access and library upload permission can set cover URLs targeting loopback or private addresses, then view responses that are valid images saved as book covers.

### References

- [bookorbit v3.14.0 Release Notes](https://github.com/bookorbit/bookorbit/releases/tag/v3.14.0) (`release-notes`)
- https://github.com/bookorbit/bookorbit/commit/08cb767052772bd30f7e18923aaf3a1c4db50ace (`patch`)
- [VulnCheck Advisory: BookOrbit before 3.14.0 SSRF via Book Dock Cover URL](https://www.vulncheck.com/advisories/bookorbit-before-3.14.0-ssrf-via-book-dock-cover-url) (`third-party-advisory`)
- https://github.com/bookorbit/bookorbit/blob/v3.13.0/server/src/modules/metadata/metadata.service.ts#L666-L674 (`technical-description`)

## Affected packages

- `bookorbit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bookorbit+in%3Atitle))
  - 3.14.0@master
  - 3.9.0@release-26.11

## Affected package maintainers

@iv-nn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610633
