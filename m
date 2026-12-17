From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs: emacs: arbitrary code execution via vhdl-mode project file loading
Date: Thu, 17 Dec 2026 12:39:54 +0000
Message-ID: <603750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603750
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4074)

## [CVE-2026-149590](https://tracker.security.nixos.org/suggestions/by-id/95886) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149590))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Emacs: emacs: arbitrary code execution via vhdl-mode project file loading**
A flaw was found in emacs. The VHDL mode automatically loads and executes script code from project setup files in the working directory without requesting user confirmation. An attacker could trick a user into opening a VHDL file in a directory containing a specially crafted project file, resulting in arbitrary code execution with the permissions of the victim user.

### References

- [RHBZ#2596484](https://bugzilla.redhat.com/show_bug.cgi?id=2596484) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-149590 (`x_refsource_REDHAT`, `vdb-entry`)
- http://www.openwall.com/lists/oss-security/2026/12/12/6

## Affected packages

- `emacs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
  - 31.1@release-26.11
- `emacs30` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30+in%3Atitle))
  - 30.2@release-26.05
- `emacs31` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31+in%3Atitle))
  - 31.1@master
  - 31.1@release-26.11
- `emacs-gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-gtk+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
  - 31.1@release-26.11
- `emacs-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-nox+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
  - 31.1@release-26.11
- `emacs-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-pgtk+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
  - 31.1@release-26.11
- `emacs30-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-nox+in%3Atitle))
  - 30.2@release-26.05
- `emacs31-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-nox+in%3Atitle))
  - 31.1@master
  - 31.1@release-26.11
- `emacs30-gtk3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-gtk3+in%3Atitle))
  - 30.2@release-26.05
- `emacs30-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-pgtk+in%3Atitle))
  - 30.2@release-26.05
- `emacs31-gtk3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-gtk3+in%3Atitle))
  - 31.1@master
  - 31.1@release-26.11
- `emacs31-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-pgtk+in%3Atitle))
  - 31.1@master
  - 31.1@release-26.11
- `emacs-macport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-macport+in%3Atitle))
  - 30.2.50@master
  - 30.2.50@release-26.05
  - 30.2.50@release-26.11
- `emacs30-macport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-macport+in%3Atitle))
  - 30.2.50@master
  - 30.2.50@release-26.05
  - 30.2.50@release-26.11

## Affected package maintainers

@jian-lin, @jwiegley, @panchoh, @AndersonTorres, @adisbladis, @kfiz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603750
