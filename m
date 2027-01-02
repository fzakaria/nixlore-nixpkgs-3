From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scrapy before 2.20.0 SSRF via Non-HTTP URL Schemes in SitemapSpider
Date: Sat, 02 Jan 2027 13:55:12 +0000
Message-ID: <610627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610627
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0069)

## [CVE-2026-163769](https://tracker.security.nixos.org/suggestions/by-id/104469) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163769))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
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

**Scrapy before 2.20.0 SSRF via Non-HTTP URL Schemes in SitemapSpider**
Scrapy before 2.20.0 contains a server-side request forgery vulnerability that allows attackers controlling a crawled website to trigger non-HTTP requests via SitemapSpider._parse_sitemap() and LinkExtractor. Attackers can list file://, ftp://, or s3:// URLs in robots.txt or sitemaps to read local files, leak FTP_USER and FTP_PASSWORD credentials, or send AWS-signed requests to attacker buckets.

### References

- [scrapy 2.20.0 Release Notes](https://github.com/scrapy/scrapy/releases/tag/2.20.0) (`release-notes`)
- [VulnCheck Advisory: Scrapy before 2.20.0 SSRF via Non-HTTP URL Schemes in SitemapSpider](https://www.vulncheck.com/advisories/CVE-2026-163769) (`third-party-advisory`)
- [GitHub Security Advisory (GHSA-q7wc-mr9r-gcjh)](https://github.com/scrapy/scrapy/security/advisories/GHSA-q7wc-mr9r-gcjh) (`vendor-advisory`)
- https://github.com/scrapy/scrapy/blob/2.19.0/scrapy/spiders/sitemap.py#L69-L117 (`technical-description`)
- https://github.com/scrapy/scrapy/commit/2b30fee435639c6194998219f97e7c00e22a49fa (`patch`)
- https://github.com/scrapy/scrapy/blob/2.19.0/scrapy/linkextractors/__init__.py#L123-L124 (`technical-description`)

## Affected packages

- `python313Packages.scrapy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.scrapy+in%3Atitle))
  - 2.17.0@release-26.11
- `python314Packages.scrapy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.scrapy+in%3Atitle))
  - 2.17.0@master
  - 2.17.0@release-26.11

## Affected package maintainers

@vinnymeller

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610627
