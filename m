From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xen: add v 4.10
Date: Sun, 04 Mar 2018 13:28:02 +0000
Message-ID: <36292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36292
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Would like to experiment with latest xen version (in particular, try to enable xen-uefi boot in NixOS - which appears to require xen >= 4.9).
This change only adds xen 4.10. It does not modify the other versions (4.5 and 4.8) and leaves the default at 4.5 to prevent breaking existing installations.

###### Current Status

- xen_4_10-vanilla, -light and -slim build
- hypervisor and dom0 boot in a vm
- oxenstored fails to start (caused by missing config file)

###### Things done

- [x] fix broken version check in generic.nix (previous string comparison broke with 4.10)
- [x] bump versions
- [x] add relevant xsa patches for 4.10
- [x] fix broken build of xen_4_10-vanilla

###### Things to do

- [ ] test, test, test

---

/CC xen maintainers: @edolstra  @oxij  @tstrobel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36292
base-commit: 25473a61ae3a1b35c73ef60651df356c0196c27b
