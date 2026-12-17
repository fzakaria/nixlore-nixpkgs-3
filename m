From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Readeck through 0.23.6 Server-Side Request Forgery via Wallabag Importer
Date: Thu, 17 Dec 2026 12:31:06 +0000
Message-ID: <603670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603670
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3996)

## [CVE-2026-151977](https://tracker.security.nixos.org/suggestions/by-id/92963) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151977))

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

**Readeck through 0.23.6 Server-Side Request Forgery via Wallabag Importer**
Readeck through 0.23.6 contains a server-side request forgery vulnerability in the Wallabag importer that allows authenticated users to reach internal hosts by supplying a crafted url form field. Attackers can submit requests to the wallabag import endpoints so wallabag.go uses http.DefaultClient against loopback, RFC1918 and link-local addresses, mapping internal HTTP services via error messages.

### References

- https://codeberg.org/readeck/readeck/issues/1415 (`issue-tracking`)
- [VulnCheck Advisory: Readeck through 0.23.6 Server-Side Request Forgery via Wallabag Importer](https://www.vulncheck.com/advisories/readeck-through-0.23.6-server-side-request-forgery-via-wallabag-importer) (`third-party-advisory`)
- https://codeberg.org/readeck/readeck/src/commit/aba83fc0b52836f2dea2ed7c02c54b8c9d9b5129/internal/httpclient/client.go#L36-L59 (`technical-description`)
- https://codeberg.org/readeck/readeck/src/commit/aba83fc0b52836f2dea2ed7c02c54b8c9d9b5129/internal/bookmarks/importer/wallabag.go#L244-L270 (`technical-description`)
- https://codeberg.org/readeck/readeck/src/commit/aba83fc0b52836f2dea2ed7c02c54b8c9d9b5129/internal/bookmarks/importer/wallabag.go#L291-L300 (`technical-description`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603670
