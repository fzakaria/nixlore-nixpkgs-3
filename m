From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pki-core: dogtag-pki: redhat-pki: pki-core: kra key status modification omits realm authorization check performed by read path
Date: Thu, 17 Dec 2026 12:38:45 +0000
Message-ID: <603737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603737
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4061)

## [CVE-2026-152659](https://tracker.security.nixos.org/suggestions/by-id/95147) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152659))

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Pki-core: dogtag-pki: redhat-pki: pki-core: kra key status modification omits realm authorization check performed by read path**
A flaw was found in pki-core. The Key Recovery Authority (KRA) key-status-modification endpoint does not perform the realm-based authorization check that other key-record operations perform, allowing an agent entitled in one authorization realm to change the status of a key belonging to a different realm without that realm's authorization.

### References

- [RHBZ#2599468](https://bugzilla.redhat.com/show_bug.cgi?id=2599468) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-152659 (`x_refsource_REDHAT`, `vdb-entry`)

## Affected packages

- `python313Packages.dogtag-pki` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.dogtag-pki+in%3Atitle))
  - 11.2.1@master
  - 11.2.1@release-26.05
  - 11.2.1@release-26.11
- `python314Packages.dogtag-pki` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.dogtag-pki+in%3Atitle))
  - 11.2.1@master
  - 11.2.1@release-26.05
  - 11.2.1@release-26.11

## Affected package maintainers

@s1341

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603737
