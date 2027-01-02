From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minari through 0.6.0 Code Execution via env_spec entry_point in metadata.json
Date: Sat, 02 Jan 2027 13:49:33 +0000
Message-ID: <610608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610608
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0050)

## [CVE-2026-163494](https://tracker.security.nixos.org/suggestions/by-id/104089) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163494))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**Minari through 0.6.0 Code Execution via env_spec entry_point in metadata.json**
Minari through 0.6.0 contains an unsafe reflection vulnerability in MinariStorage.read() and recover_environment() that passes untrusted env_spec data from metadata.json to gym.make(). Attackers can supply a crafted dataset whose entry_point and kwargs cause gym.make() to import attacker-chosen modules, executing commands when users call minari.load_dataset().

### References

- https://github.com/Farama-Foundation/Minari/issues/425 (`issue-tracking`)
- https://github.com/Farama-Foundation/Minari/commit/49cbe35317bbe168bbef883ae9e52bc623560b6e (`patch`)
- https://github.com/Farama-Foundation/Minari/blob/v0.6.0/minari/dataset/minari_storage.py#L93-L102 (`technical-description`)
- [VulnCheck Advisory: Minari through 0.6.0 Code Execution via env_spec entry_point in metadata.json](https://www.vulncheck.com/advisories/minari-through-0.6.0-code-execution-via-env-spec-entry-point-in-metadata-json) (`third-party-advisory`)

## Affected packages

- `minari` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minari+in%3Atitle))
  - 0.6.0@master
  - 0.6.0@release-26.11
- `pkgsRocm.minari` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.minari+in%3Atitle))
  - 0.6.0@master
- `python313Packages.minari` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.minari+in%3Atitle))
  - 0.6.0@release-26.11
- `python314Packages.minari` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.minari+in%3Atitle))
  - 0.6.0@master
  - 0.6.0@release-26.11
- `pkgsRocm.python3Packages.minari` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.minari+in%3Atitle))
  - 0.6.0@master
  - 0.6.0@release-26.11

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610608
