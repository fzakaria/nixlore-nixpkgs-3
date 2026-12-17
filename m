From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypiserver through 2.4.3 Cross-Site Request Forgery via remove_pkg Action
Date: Thu, 17 Dec 2026 12:32:34 +0000
Message-ID: <603679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603679
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4005)

## [CVE-2026-151152](https://tracker.security.nixos.org/suggestions/by-id/93210) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151152))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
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
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**pypiserver through 2.4.3 Cross-Site Request Forgery via remove_pkg Action**
pypiserver through 2.4.3 contains a cross-site request forgery vulnerability in the update() handler for POST / that allows remote attackers to delete hosted packages. Attackers can lure a user with cached HTTP Basic credentials to a page auto-submitting a form with :action=remove_pkg, causing removal of the named package release.

### References

- https://github.com/pypiserver/pypiserver/pull/766 (`issue-tracking`, `patch`)
- https://github.com/pypiserver/pypiserver/issues/761 (`issue-tracking`)
- https://github.com/pypiserver/pypiserver/blob/v2.4.3/pypiserver/_app.py#L51-L68 (`technical-description`)
- https://github.com/pypiserver/pypiserver/blob/v2.4.3/pypiserver/_app.py#L139-L153 (`technical-description`)
- https://github.com/pypiserver/pypiserver/blob/v2.4.3/pypiserver/_app.py#L206-L219 (`technical-description`)
- [VulnCheck Advisory: pypiserver through 2.4.3 Cross-Site Request Forgery via remove_pkg Action](https://www.vulncheck.com/advisories/pypiserver-through-2.4.3-cross-site-request-forgery-via-remove-pkg-action) (`third-party-advisory`)

## Affected packages

- `pypiserver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pypiserver+in%3Atitle))
  - 2.4.1@master
  - 2.4.1@release-26.05
  - 2.4.1@release-26.11
- `python313Packages.pypiserver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pypiserver+in%3Atitle))
  - 2.4.1@master
  - 2.4.1@release-26.05
  - 2.4.1@release-26.11
- `python314Packages.pypiserver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pypiserver+in%3Atitle))
  - 2.4.1@master
  - 2.4.1@release-26.05
  - 2.4.1@release-26.11

## Affected package maintainers

@austinbutler

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603679
