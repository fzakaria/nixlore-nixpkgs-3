From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DVC through 3.68.0 Arbitrary File Write via Symlinked Output Path
Date: Sat, 02 Jan 2027 13:54:34 +0000
Message-ID: <610620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610620
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0062)

## [CVE-2027-26732](https://tracker.security.nixos.org/suggestions/by-id/104371) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2027-26732))

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**DVC through 3.68.0 Arbitrary File Write via Symlinked Output Path**
DVC through 3.68.0 contains an improper link resolution vulnerability in the Output.is_in_repo check that allows attackers to write files outside the workspace by committing symlinked directories. Attackers can publish a crafted repository declaring outputs beneath a symlink so dvc checkout or dvc pull overwrites arbitrary user-writable files.

### References

- [VulnCheck Advisory: DVC through 3.68.0 Arbitrary File Write via Symlinked Output Path](https://www.vulncheck.com/advisories/CVE-2027-26732) (`third-party-advisory`)
- https://github.com/treeverse/dvc/blob/3.68.0/dvc/output.py#L493-L501 (`technical-description`)

## Affected packages

- `dvc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dvc+in%3Atitle))
  - 3.67.1@master
  - 3.67.1@release-26.11
- `dvc-with-remotes` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dvc-with-remotes+in%3Atitle))
  - 3.67.1@master
  - 3.67.1@release-26.11
- `python313Packages.dvc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.dvc+in%3Atitle))
  - 3.67.1@release-26.11

## Affected package maintainers

@fabaff, @CMCDragonkai

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610620
