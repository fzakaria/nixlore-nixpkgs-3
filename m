From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docs before 6.2.0 Improper Access Control via media-auth Attachment Authorization
Date: Wed, 23 Dec 2026 14:44:21 +0000
Message-ID: <606457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606457
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4108)

## [CVE-2026-156297](https://tracker.security.nixos.org/suggestions/by-id/97809) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156297))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**Docs before 6.2.0 Improper Access Control via media-auth Attachment Authorization**
Docs (La Suite numerique) before 6.2.0 contains an improper access control vulnerability in the media_auth action of DocumentViewSet that fails to exclude soft-deleted documents when authorizing attachment access. Unauthenticated attackers holding attachment URLs of soft-deleted public documents, or former readers of deleted restricted documents, can keep downloading attachments from object storage after deletion.

### References

- https://github.com/suitenumerique/docs/pull/3123 (`patch`, `issue-tracking`)
- [docs v6.2.0 Release Notes](https://github.com/suitenumerique/docs/releases/tag/v6.2.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-j526-gmx6-hcrv)](https://github.com/suitenumerique/docs/security/advisories/GHSA-j526-gmx6-hcrv) (`vendor-advisory`)
- https://github.com/suitenumerique/docs/commit/0664ab3e5683031457d9af6fcf10e81668c21a53 (`patch`)
- https://github.com/suitenumerique/docs/blob/v6.1.0/src/backend/core/api/viewsets.py#L2199-L2259 (`technical-description`)
- [VulnCheck Advisory: Docs before 6.2.0 Improper Access Control via media-auth Attachment Authorization](https://www.vulncheck.com/advisories/docs-before-6.2.0-improper-access-control-via-media-auth-attachment-authorization) (`third-party-advisory`)

## Affected packages

- `lasuite-docs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lasuite-docs+in%3Atitle))
  - 6.1.1@master
  - 5.4.1@release-26.05
  - 6.1.0@release-26.11

## Affected package maintainers

@Ma27, @soyouzpanda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606457
