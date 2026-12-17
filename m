From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hacdias WebDAV 5.14.2 before 5.15.1 Authorization Bypass via Path Rule Shadowing
Date: Thu, 17 Dec 2026 12:39:09 +0000
Message-ID: <603742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603742
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4066)

## [CVE-2026-150516](https://tracker.security.nixos.org/suggestions/by-id/95466) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150516))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Hacdias WebDAV 5.14.2 before 5.15.1 Authorization Bypass via Path Rule Shadowing**
Hacdias WebDAV 5.14.2 before 5.15.1 contains an incorrect authorization vulnerability in UserPermissions.allowedAt in lib/permissions.go that applies broader path rules to bare collection requests. Attackers can MOVE, COPY, DELETE, or PROPFIND a denied collection like /data/secret using permissions of a broader /data/ rule, reading or deleting protected files, unauthenticated when no users block exists.

### References

- [webdav v5.15.1 Release Notes](https://github.com/hacdias/webdav/releases/tag/v5.15.1) (`release-notes`)
- https://github.com/hacdias/webdav/blob/v5.15.0/lib/permissions.go#L38-L47 (`technical-description`)
- [GitHub Security Advisory (GHSA-93vf-vcw9-7v4f)](https://github.com/hacdias/webdav/security/advisories/GHSA-93vf-vcw9-7v4f) (`exploit`, `vendor-advisory`)
- https://github.com/hacdias/webdav/blob/v5.15.0/lib/permissions.go#L94-L114 (`technical-description`)
- https://github.com/hacdias/webdav/commit/3ded167a52b0babc082d2a2fb3cfa6c3f873209e (`patch`)
- [VulnCheck Advisory: Hacdias WebDAV 5.14.2 before 5.15.1 Authorization Bypass via Path Rule Shadowing](https://www.vulncheck.com/advisories/hacdias-webdav-5.14.2-before-5.15.1-authorization-bypass-via-path-rule-shadowing) (`third-party-advisory`)

## Affected packages

- `webdav` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+webdav+in%3Atitle))
  - 5.18.0@master
  - 5.11.9@release-26.05
  - 5.17.3@release-26.11

## Affected package maintainers

@pbsds, @pmeiyu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603742
