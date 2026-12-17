From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AzPainter 3.0.0 through 3.0.13 Out-of-Bounds Read via mlk_psd_load.c PSD Loader
Date: Thu, 17 Dec 2026 12:35:15 +0000
Message-ID: <603698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603698
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4024)

## [CVE-2026-151652](https://tracker.security.nixos.org/suggestions/by-id/93671) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151652))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**AzPainter 3.0.0 through 3.0.13 Out-of-Bounds Read via mlk_psd_load.c PSD Loader**
AzPainter 3.0.0 through 3.0.13 contains an out-of-bounds read vulnerability in _read_layerinfo_ex_keys() and _read_layerinfoex_list() because 8BIM item sizes are not checked against the remaining block size. Attackers can trick users into opening a crafted PSD file whose oversized item size wraps the unsigned remaining size, causing reads beyond the buffer that crash AzPainter.

### References

- https://gitlab.com/azelpg/azpainter/-/commit/542fbeb6440fa2c0e961f92f9ea25be4878934e4 (`patch`)
- https://gitlab.com/azelpg/azpainter/-/commit/8666e3b394c7f1555a76d6e5ae26b424b27c705b (`patch`)
- https://gitlab.com/azelpg/azpainter/-/blob/v3.0.13/mlk/src/image/mlk_psd_load.c#L639-L659 (`technical-description`)
- https://gitlab.com/azelpg/azpainter/-/blob/v3.0.13/mlk/src/image/mlk_psd_load.c#L929-L964 (`technical-description`)
- [VulnCheck Advisory: AzPainter 3.0.0 through 3.0.13 Out-of-Bounds Read via mlk_psd_load.c PSD Loader](https://www.vulncheck.com/advisories/azpainter-3.0.0-through-3.0.13-out-of-bounds-read-via-mlk-psd-load-c-psd-loader) (`third-party-advisory`)

## Affected packages

- `azpainter` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+azpainter+in%3Atitle))
  - 3.0.12@master
  - 3.0.12@release-26.05
  - 3.0.12@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603698
