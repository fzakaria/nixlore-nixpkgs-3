From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvncserver: 0.9.11 -> 0.9.12
Date: Thu, 28 Nov 2019 16:57:55 +0000
Message-ID: <74514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74514
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Vuln roundup #73664 -- unstable channel

Version bump from 0.9.11 to 0.9.12 fixes:
* CVE-2018-6307
* CVE-2018-15126
* CVE-2018-15127
* CVE-2018-20019
* CVE-2018-20020
* CVE-2018-20021
* CVE-2018-20022
* CVE-2018-20023
* CVE-2018-20024
* CVE-2018-20748
* CVE-2018-20749

Upstream changelog is at https://github.com/LibVNC/libvncserver/releases/tag/LibVNCServer-0.9.12

Plus add two upstream patches to fix:
* CVE-2018-20750
* CVE-2019-15681

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c

---

Result of `nix-review` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- blink (virt-manager-qt)

  10 package were build:
- aqemu (virt-manager-qt)
  - gnome3.gnome-control-center (virt-manager-qt)
  - gnome3.gnome-remote-desktop (virt-manager-qt)
  - kdeApplications.krdc (virt-manager-qt)
  - kdeApplications.krfb (virt-manager-qt)
  - libvncserver (virt-manager-qt)
  - remmina (virt-manager-qt)
  - virtmanager-qt (virt-manager-qt)
  - virtscreen (virt-manager-qt)
  - x11vnc (virt-manager-qt)

`blink` is already failing on Hydra, because of `python27Packages.python-otr`
```console
builder for '/nix/store/gwl3yipahap9gxxdbcgf3l8s8f3zmmr2-python2.7-python-otr-1.2.0.drv' failed with exit code 1; last 10 log lines:
      from zope.interface import Interface, implements
  ImportError: No module named zope.interface
  
  
  ----------------------------------------------------------------------
  Ran 1 test in 0.000s
  
  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
cannot build derivation '/nix/store/a8qry41l7m42bqfsqm132wv8srnvbzkq-python2.7-sipsimple-3.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sdbwy0dycbaw4vayj2x19s2d1zxg4yvg-blink-3.2.0.drv': 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74514
base-commit: 6317f5b81cedb5396f95b522afa84bc5059c3c1e
