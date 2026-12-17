From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Readeck through 0.23.6 SSRF via Incomplete Default Denied IP Ranges
Date: Thu, 17 Dec 2026 12:36:16 +0000
Message-ID: <603712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603712
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4037)

## [CVE-2026-152620](https://tracker.security.nixos.org/suggestions/by-id/94028) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152620))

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

**Readeck through 0.23.6 SSRF via Incomplete Default Denied IP Ranges**
Readeck through 0.23.6 contains a server-side request forgery vulnerability that allows authenticated users to reach internal hosts because the default Extractor.DeniedIPs list omits ranges like 100.64.0.0/10. Attackers can submit bookmark URLs targeting CGNAT or Tailscale addresses, bypassing the dial-time check in internal/httpclient/client.go, and read internal service responses through stored bookmark content.

### References

- https://codeberg.org/readeck/readeck/issues/1417 (`issue-tracking`)
- https://codeberg.org/readeck/readeck/releases/tag/0.23.6 (`release-notes`)
- https://codeberg.org/readeck/readeck/src/tag/0.23.6/configs/configs.go#L395-L405 (`technical-description`)
- https://codeberg.org/readeck/readeck/src/tag/0.23.6/internal/httpclient/client.go#L36-L59 (`technical-description`)
- [VulnCheck Advisory: Readeck through 0.23.6 SSRF via Incomplete Default Denied IP Ranges](https://www.vulncheck.com/advisories/readeck-through-0.23.6-ssrf-via-incomplete-default-denied-ip-ranges) (`third-party-advisory`)

## Affected packages

- `readeck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+readeck+in%3Atitle))
  - 0.23.6@master
  - 0.22.3@release-26.05
  - 0.23.6@release-26.11

## Affected package maintainers

@linsui, @JulienMalka

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603712
