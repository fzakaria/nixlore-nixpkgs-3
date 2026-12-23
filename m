From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ComfyUI-Manager 2.48.1 before 3.43.2 and 4.0 before 4.4.2 Missing Authentication via Credential Routes
Date: Wed, 23 Dec 2026 14:44:32 +0000
Message-ID: <606459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606459
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4110)

## [CVE-2026-156189](https://tracker.security.nixos.org/suggestions/by-id/97935) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156189))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**ComfyUI-Manager 2.48.1 before 3.43.2 and 4.0 before 4.4.2 Missing Authentication via Credential Routes**
ComfyUI-Manager 2.48.1 before 3.43.2 and 4.0 before 4.4.2 contains a missing authentication vulnerability in share_3rdparty.py routes that return saved sharing credentials. Unauthenticated attackers reaching an exposed ComfyUI server can request get_matrix_auth, youml/settings, get_openart_auth, or get_comfyworkflows_auth to read Matrix passwords and third-party API tokens.

### References

- [GitHub Security Advisory (GHSA-9jhg-2m86-wg34)](https://github.com/Comfy-Org/ComfyUI-Manager/security/advisories/GHSA-9jhg-2m86-wg34) (`vendor-advisory`)
- https://github.com/Comfy-Org/ComfyUI-Manager/commit/13a10217e73ea12294b7380dc477cf6d3463fda8 (`patch`)
- https://github.com/Comfy-Org/ComfyUI-Manager/commit/480dc05d99141908bfe6e23a872ee94f5db773b7 (`patch`)
- https://github.com/Comfy-Org/ComfyUI-Manager/blob/cd9114a933c817f7b1b71bc69f9d2e9d9dc83961/comfyui_manager/glob/share_3rdparty.py#L33-L82 (`technical-description`)
- [VulnCheck Advisory: ComfyUI-Manager 2.48.1 before 3.43.2 and 4.0 before 4.4.2 Missing Authentication via Credential Routes](https://www.vulncheck.com/advisories/comfyui-manager-2.48.1-before-3.43.2-and-4.0-before-4.4.2-missing-authentication-via-credential-routes) (`third-party-advisory`)

## Affected packages

- `python313Packages.comfyui-manager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.comfyui-manager+in%3Atitle))
  - 4.2.2@master
  - 4.2.2@release-26.11
- `python314Packages.comfyui-manager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.comfyui-manager+in%3Atitle))
  - 4.2.2@master
  - 4.2.2@release-26.11
- `pkgsRocm.python3Packages.comfyui-manager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.comfyui-manager+in%3Atitle))
  - 4.2.2@master

## Affected package maintainers

@SuperSandro2000, @knightfemale, @caniko

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606459
