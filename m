From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre before 9.22.0 Code Execution via Content Server Recipe Filter Bypass
Date: Sat, 02 Jan 2027 12:14:21 +0000
Message-ID: <610523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610523
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0002)

## [CVE-2026-163888](https://tracker.security.nixos.org/suggestions/by-id/104513) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163888))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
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

**calibre before 9.22.0 Code Execution via Content Server Recipe Filter Bypass**
calibre before 9.22.0 contains an incomplete recipe filter in is_recipe_fmt() that allows authenticated Content server users to execute code by bypassing recipe format checks. Attackers with default write access can upload a ZIP containing a .recipe file or a reoriginal_cipe format, then trigger conversion so RecipeInput executes embedded Python as the calibre-server account.

### References

- [VulnCheck Advisory: calibre before 9.22.0 Code Execution via Content Server Recipe Filter Bypass](https://www.vulncheck.com/advisories/CVE-2026-163888) (`third-party-advisory`)
- [calibre v9.22.0 Release Notes](https://github.com/kovidgoyal/calibre/releases/tag/v9.22.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-rvmm-qq4j-hf3r)](https://github.com/kovidgoyal/calibre/security/advisories/GHSA-rvmm-qq4j-hf3r) (`vendor-advisory`)
- https://github.com/kovidgoyal/calibre/blob/v9.21.0/src/calibre/srv/utils.py#L478-L482 (`technical-description`)
- https://github.com/kovidgoyal/calibre/commit/ea9b549a5a5733185ae7ea6ff97159a99c53eb77 (`patch`)
- https://github.com/kovidgoyal/calibre/blob/v9.21.0/src/calibre/ebooks/conversion/archives.py#L13-L29 (`technical-description`)
- https://github.com/kovidgoyal/calibre/blob/v9.21.0/src/calibre/ebooks/conversion/plumber.py#L965-L973 (`technical-description`)

## Affected packages

- `calibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calibre+in%3Atitle))
  - 9.17.0@master
  - 9.17.0@release-26.11
- `pkgsRocm.calibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.calibre+in%3Atitle))
  - 9.17.0@master
  - 9.17.0@release-26.11
- `calibre-no-speech` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calibre-no-speech+in%3Atitle))
  - 9.17.0@master
  - 9.17.0@release-26.11
- `pkgsRocm.calibre-no-speech` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.calibre-no-speech+in%3Atitle))
  - 9.17.0@master
  - 9.17.0@release-26.11

## Affected package maintainers

@sempiternal-aurora, @pSub

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610523
