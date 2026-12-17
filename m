From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librepo: librepo: integer overflow in xml parser leads to out-of-bounds write when parsing crafted repository metadata
Date: Thu, 17 Dec 2026 12:39:00 +0000
Message-ID: <603741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603741
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4065)

## [CVE-2026-154031](https://tracker.security.nixos.org/suggestions/by-id/95436) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154031))

**6.6 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Librepo: librepo: integer overflow in xml parser leads to out-of-bounds write when parsing crafted repository metadata**
A flaw was found in librepo, the library Red Hat Enterprise Linux package-management tools use to download and read repository information. An integer overflow in the handling of element text while parsing repository metadata allows an attacker controlling repository content to make the client write out of bounds on the heap during a routine, possibly unattended metadata refresh. A successful exploitation can cause memory corruption in the package-management process, which typically runs with root privileges; a crash (denial of service) is possible even where code execution is not achieved. Red Hat shipped repositories are not exposed; the attack requires a third-party repository the attacker controls or can intercept.

### References

- [RHBZ#2599643](https://bugzilla.redhat.com/show_bug.cgi?id=2599643) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-154031 (`x_refsource_REDHAT`, `vdb-entry`)

## Affected packages

- `librepo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librepo+in%3Atitle))
  - 1.20.0@master
  - 1.20.0@release-26.05
  - 1.20.0@release-26.11
- `python313Packages.librepo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.librepo+in%3Atitle))
  - 1.20.0@master
  - 1.20.0@release-26.05
  - 1.20.0@release-26.11
- `python314Packages.librepo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.librepo+in%3Atitle))
  - 1.20.0@master
  - 1.20.0@release-26.05
  - 1.20.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603741
