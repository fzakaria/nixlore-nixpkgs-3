From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buildbot through 4.4.0rc1 Secret Disclosure via Unredacted Build Properties API
Date: Thu, 17 Dec 2026 12:39:29 +0000
Message-ID: <603745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603745
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4069)

## [CVE-2026-154385](https://tracker.security.nixos.org/suggestions/by-id/95629) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154385))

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

**Buildbot through 4.4.0rc1 Secret Disclosure via Unredacted Build Properties API**
Buildbot through 4.4.0rc1 contains an improper removal of sensitive information vulnerability that allows users with build read access to retrieve plaintext secrets from build properties. Attackers, including anonymous users under the default www configuration, can query the builds properties REST API endpoints to obtain util.Secret values persisted unredacted by Properties.setBuildProperties().

### References

- https://github.com/buildbot/buildbot/issues/9275 (`issue-tracking`)
- https://github.com/buildbot/buildbot/commit/1f13da5b5887638097c7c23eaec8037770e2080a (`patch`)
- https://github.com/buildbot/buildbot/blob/v4.3.0/master/buildbot/steps/master.py#L194-L208 (`technical-description`)
- https://github.com/buildbot/buildbot/blob/v4.3.0/master/buildbot/data/properties.py#L43-L55 (`technical-description`)
- https://github.com/buildbot/buildbot/blob/v4.3.0/master/buildbot/data/properties.py#L126-L143 (`technical-description`)
- [VulnCheck Advisory: Buildbot through 4.4.0rc1 Secret Disclosure via Unredacted Build Properties API](https://www.vulncheck.com/advisories/buildbot-through-4.4-0rc1-secret-disclosure-via-unredacted-build-properties-api) (`third-party-advisory`)

## Affected packages

- `buildbot` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildbot+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
  - 4.3.0@release-26.11
- `buildbot-ui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildbot-ui+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
  - 4.3.0@release-26.11
- `buildbot-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildbot-full+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
  - 4.3.0@release-26.11
- `buildbotPackages.buildbot` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildbotPackages.buildbot+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
  - 4.3.0@release-26.11
- `buildbotPackages.buildbot-ui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildbotPackages.buildbot-ui+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
  - 4.3.0@release-26.11
- `buildbotPackages.buildbot-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildbotPackages.buildbot-full+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
  - 4.3.0@release-26.11

## Affected package maintainers

@Mic92, @lopsided98

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603745
