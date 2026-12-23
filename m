From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AFFiNE through 0.27.4 Authorization Bypass via Prefixed Document ID
Date: Wed, 23 Dec 2026 14:49:58 +0000
Message-ID: <606505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606505
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4154)

## [CVE-2026-158224](https://tracker.security.nixos.org/suggestions/by-id/99908) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158224))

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

**AFFiNE through 0.27.4 Authorization Bypass via Prefixed Document ID**
AFFiNE through 0.27.4 contains an authorization bypass vulnerability in the REST document and history endpoints that allows workspace members to read restricted documents by supplying prefixed document IDs. Attackers can request a guid prefixed with page: or space: so the Doc.Read check falls back to workspace defaults, exposing restricted document content and edit history.

### References

- https://github.com/toeverything/AFFiNE/pull/15571 (`patch`, `issue-tracking`)
- [AFFiNE v0.27.5-beta.2 Release Notes](https://github.com/toeverything/AFFiNE/releases/tag/v0.27.5-beta.2) (`release-notes`)
- https://github.com/toeverything/AFFiNE/commit/8c5937111b931ea5ea6eddb96968de9b549c50d0 (`patch`)
- [VulnCheck Advisory: AFFiNE through 0.27.4 Authorization Bypass via Prefixed Document ID](https://www.vulncheck.com/advisories/affine-through-0.27.4-authorization-bypass-via-prefixed-document-id) (`third-party-advisory`)
- https://github.com/toeverything/AFFiNE/blob/v0.27.4/packages/backend/server/src/core/workspaces/controller.ts#L184-L197 (`technical-description`)
- https://github.com/toeverything/AFFiNE/blob/v0.27.4/packages/backend/server/src/core/workspaces/controller.ts#L345-L356 (`technical-description`)

## Affected packages

- `affine` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+affine+in%3Atitle))
  - 0.26.7@master
  - 0.26.6@release-26.05
  - 0.26.7@release-26.11
- `affine-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+affine-bin+in%3Atitle))
  - 0.18.1@master
  - 0.18.1@release-26.05
  - 0.18.1@release-26.11

## Affected package maintainers

@ri-char, @xiaoxiangmoe

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606505
