From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libcomps: libcomps: crash via use-after-free in radix-tree key deletion
Date: Wed, 23 Dec 2026 14:46:12 +0000
Message-ID: <606472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606472
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4121)

## [CVE-2026-156656](https://tracker.security.nixos.org/suggestions/by-id/98275) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156656))

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Libcomps: libcomps: crash via use-after-free in radix-tree key deletion**
A flaw was found in libcomps. A local attacker can trigger this vulnerability by deleting specific dictionary keys that share prefixes with sibling entries, resulting in improper memory cleanup. This flaw leads to a heap use-after-free condition and subsequent NULL pointer dereference, causing an application crash and Denial of Service (DoS).

### References

- [RHBZ#2604226](https://bugzilla.redhat.com/show_bug.cgi?id=2604226) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-156656 (`x_refsource_REDHAT`, `vdb-entry`)
- https://github.com/rpm-software-management/libcomps/issues/180

## Affected packages

- `libcomps` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libcomps+in%3Atitle))
  - 0.1.25@master
  - 0.1.24@release-26.05
  - 0.1.25@release-26.11
- `python313Packages.libcomps` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.libcomps+in%3Atitle))
  - 0.1.25@master
  - 0.1.24@release-26.05
  - 0.1.25@release-26.11
- `python314Packages.libcomps` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.libcomps+in%3Atitle))
  - 0.1.25@master
  - 0.1.24@release-26.05
  - 0.1.25@release-26.11

## Affected package maintainers

@katexochen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606472
