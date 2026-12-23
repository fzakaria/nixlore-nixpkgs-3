From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dawarich before 1.26.0 Insecure Deserialization via Oj Object Mode in Data Import
Date: Wed, 23 Dec 2026 14:48:21 +0000
Message-ID: <606489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606489
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4138)

## [CVE-2026-158232](https://tracker.security.nixos.org/suggestions/by-id/99600) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158232))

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

**Dawarich before 1.26.0 Insecure Deserialization via Oj Object Mode in Data Import**
Dawarich before 1.26.0 contains an insecure deserialization vulnerability that allows authenticated users to instantiate arbitrary Ruby classes by uploading import files parsed with bare Oj.load in object mode. Attackers can upload user archives or OwnTracks .rec files containing Oj ^o or ^c tagged JSON lines to achieve remote code execution through gadget chains in the background import worker.

### References

- [dawarich 1.26.0 Release Notes](https://github.com/Freika/dawarich/releases/tag/1.26.0) (`release-notes`)
- https://github.com/Freika/dawarich/blob/1.25.0/config/initializers/oj.rb#L3 (`technical-description`)
- https://github.com/Freika/dawarich/commit/08266155f644606823f18aa141129ce7089b5ae1 (`patch`)
- https://github.com/Freika/dawarich/commit/d9896716e324518521aa333246e6fd7df07b9c8a (`patch`)
- https://github.com/Freika/dawarich/blob/1.25.0/app/services/own_tracks/rec_parser.rb#L18 (`technical-description`)
- https://github.com/Freika/dawarich/blob/1.22.0/app/services/users/import_data/v2_handler.rb#L101-L129 (`technical-description`)
- [VulnCheck Advisory: Dawarich before 1.26.0 Insecure Deserialization via Oj Object Mode in Data Import](https://www.vulncheck.com/advisories/dawarich-before-1.26.0-insecure-deserialization-via-oj-object-mode-in-data-import) (`third-party-advisory`)

## Affected packages

- `dawarich` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dawarich+in%3Atitle))
  - 1.25.0@master
  - 1.7.5@release-26.05
  - 1.23.0@release-26.11

## Affected package maintainers

@hesiod, @diogotcorreia

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606489
