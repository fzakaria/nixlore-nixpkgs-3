From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitmagnet 0.1.0 through 0.10.0 Cross-Site Request Forgery via /graphql and /import
Date: Wed, 23 Dec 2026 14:46:38 +0000
Message-ID: <606475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606475
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4124)

## [CVE-2026-156780](https://tracker.security.nixos.org/suggestions/by-id/98354) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156780))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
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
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**bitmagnet 0.1.0 through 0.10.0 Cross-Site Request Forgery via /graphql and /import**
bitmagnet 0.1.0 through 0.10.0 contains a cross-site request forgery vulnerability caused by a permissive default CORS policy and missing CSRF or Origin checks. Attackers can lure users of localhost or LAN instances to malicious pages that read the torrent index, run destructive mutations like torrent.delete, or write records via /import.

### References

- https://github.com/bitmagnet-io/bitmagnet/issues/538 (`issue-tracking`)
- https://github.com/bitmagnet-io/bitmagnet/blob/v0.10.0/internal/gql/httpserver/httpserver.go#L52-L71 (`technical-description`)
- https://github.com/bitmagnet-io/bitmagnet/blob/v0.10.0/internal/boilerplate/httpserver/config.go#L51-L58 (`technical-description`)
- https://github.com/bitmagnet-io/bitmagnet/blob/v0.10.0/internal/importer/httpserver/httpserver.go#L53-L59 (`technical-description`)
- [VulnCheck Advisory: bitmagnet 0.1.0 through 0.10.0 Cross-Site Request Forgery via /graphql and /import](https://www.vulncheck.com/advisories/bitmagnet-0.1.0-through-0.10.0-cross-site-request-forgery-via-graphql-and-import) (`third-party-advisory`)

## Affected packages

- `bitmagnet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bitmagnet+in%3Atitle))
  - 0.10.0@master
  - 0.10.0@release-26.05
  - 0.10.0@release-26.11

## Affected package maintainers

@viraptor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606475
