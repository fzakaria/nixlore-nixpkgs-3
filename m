From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pymemcache 3.5.0 through 4.0.0 CRLF Injection via Whitespace-Only Key
Date: Sat, 02 Jan 2027 13:45:09 +0000
Message-ID: <610578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610578
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0021)

## [CVE-2026-162449](https://tracker.security.nixos.org/suggestions/by-id/103342) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162449))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Pymemcache 3.5.0 through 4.0.0 CRLF Injection via Whitespace-Only Key**
Pymemcache 3.5.0 through 4.0.0 contains a CRLF injection vulnerability in check_key_helper() that accepts keys made only of whitespace, such as CRLF sequences. Attackers controlling the key and value in set() or get_many() without key_prefix can inject memcached commands to overwrite, delete, or flush cache entries.

### References

- https://github.com/pinterest/pymemcache/pull/663 (`patch`, `issue-tracking`)
- https://github.com/pinterest/pymemcache/issues/662 (`issue-tracking`)
- https://github.com/pinterest/pymemcache/blob/v4.0.0/pymemcache/client/base.py#L113-L124 (`technical-description`)
- [VulnCheck Advisory: Pymemcache 3.5.0 through 4.0.0 CRLF Injection via Whitespace-Only Key](https://www.vulncheck.com/advisories/pymemcache-3.5.0-through-4.0.0-crlf-injection-via-whitespace-only-key) (`third-party-advisory`)

## Affected packages

- `python313Packages.pymemcache` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pymemcache+in%3Atitle))
  - 4.0.0@release-26.11
- `python314Packages.pymemcache` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pymemcache+in%3Atitle))
  - 4.0.0@master
  - 4.0.0@release-26.11
- `python315Packages.pymemcache` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python315Packages.pymemcache+in%3Atitle))
  - 4.0.0@master

## Affected package maintainers

@fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610578
