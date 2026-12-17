From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Field-Level Security Bypass via terms_lookup Document-Level Security in OpenSearch Security Plugin
Date: Thu, 17 Dec 2026 12:38:54 +0000
Message-ID: <603739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603739
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4063)

## [CVE-2026-151802](https://tracker.security.nixos.org/suggestions/by-id/95323) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151802))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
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

**Field-Level Security Bypass via terms_lookup Document-Level Security in OpenSearch Security Plugin**
Incorrect authorization exists in the Field-Level Security enforcement logic in the OpenSearch Security plugin versions 3.0.0 through 3.9.0. This might allow a remote user with read access to multiple indices to bypass Field-Level Security restrictions and access protected data fields via a crafted multi-index search request. This affects clusters where a Document-Level Security rule on another index uses a terms_lookup that references the protected index.

To remediate this issue, users should upgrade to OpenSearch 3.10.0. For Amazon OpenSearch Service, the fix is available in all affected versions through a service software update. Users should update their domains to the latest service software version.

### References

- https://opensearch.org/blog/explore-opensearch-3-10/ (`release-notes`)
- https://aws.amazon.com/security/security-bulletins/2026-222-aws/ (`vendor-advisory`)
- https://github.com/opensearch-project/security/releases/tag/3.10.0.0 (`patch`, `release-notes`)
- https://github.com/opensearch-project/security/security/advisories/GHSA-x6gm-jvgm-mm8x (`third-party-advisory`)

## Affected packages

- `opensearch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensearch+in%3Atitle))
  - 3.5.0@master
  - 3.5.0@release-26.05
  - 3.5.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603739
