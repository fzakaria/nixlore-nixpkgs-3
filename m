From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dnf5: unauthenticated local root via dnf5daemon-server and libdnf5
Date: Wed, 23 Dec 2026 14:45:49 +0000
Message-ID: <606469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606469
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4118)

## [CVE-2026-144748](https://tracker.security.nixos.org/suggestions/by-id/98183) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144748))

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

**Dnf5: unauthenticated local root via dnf5daemon-server and libdnf5**
A flaw was found in dnf5. The dnf5daemon-server D-Bus service, used by GNOME Software, performs no authorization when opening a session, accepts a caller-supplied repository variable, and skips the authorization check on download-only offline transactions. As a result, a local unprivileged user can make the root daemon load and store attacker-controlled repository metadata during an offline transaction. When libdnf5 stores environment group (comps) definitions from that metadata, it constructs the output file path from a group ID without validation and follows symlinks when writing, allowing arbitrary files to be overwritten with root privileges and resulting in local privilege escalation to root. The libdnf5 write can also be triggered by any repository whose comps metadata is loaded during an offline transaction, including in administrator-authorized updates. Systems shipping the affected dnf5 packages, including default Fedora Workstation installations, are affected.

### References

- [RHBZ#2598317](https://bugzilla.redhat.com/show_bug.cgi?id=2598317) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-144748 (`vdb-entry`, `x_refsource_REDHAT`)
- https://github.com/rpm-software-management/dnf5/commit/6fdd519b3a40e01e5f3ff10ff883cca6a40d6fe4
- https://github.com/rpm-software-management/dnf5/commit/741e6601b439a1264cf84e1976b87c55b35f3bc3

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606469
