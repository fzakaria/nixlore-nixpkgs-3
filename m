From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dnf5: unauthorized offline transaction staging with signature checks disabled
Date: Wed, 23 Dec 2026 14:46:20 +0000
Message-ID: <606474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606474
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4123)

## [CVE-2026-144981](https://tracker.security.nixos.org/suggestions/by-id/98295) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144981))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Dnf5: unauthorized offline transaction staging with signature checks disabled**
A flaw was found in dnf5. The dnf5daemon-server do_transaction D-Bus method skips authorization checks when the transaction is marked download-only, even when it stages an offline update, and the staged transaction is not bound to the user who prepared it. A local unprivileged user can exploit this to choose the packages that the next offline system update installs with root privileges at boot, without a password. When dnf5 executes the staged transaction, it installs the packages with OpenPGP signature checks disabled, so they are never signature-verified. This can lead to a full system compromise, for example by installing an older, vulnerable version of a package. Systems shipping the affected dnf5 packages, including default Fedora Workstation installations, are affected.

### References

- [RHBZ#2598306](https://bugzilla.redhat.com/show_bug.cgi?id=2598306) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-144981 (`vdb-entry`, `x_refsource_REDHAT`)
- https://github.com/rpm-software-management/dnf5/commit/ca3b3c52c41ae905ae52aa75a80bd4f11c5ac138

## Affected packages

- `dnf5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dnf5+in%3Atitle))
  - 5.4.6.0@master
  - 5.4.2.1@release-26.05
  - 5.4.6.0@release-26.11

## Affected package maintainers

@malt3, @katexochen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606474
