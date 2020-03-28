From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] perlPackages.CryptSSLeay: 0.72 -> 0.73_06
Date: Sat, 28 Mar 2020 02:08:49 +0000
Message-ID: <83565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83565
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #81438

###### Motivation for this change

ZHF: #80379

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----

Result of `nixpkgs-review pr 83565` [1](https://github.com/Mic92/nixpkgs-review)

  58 package marked as broken and skipped:
- clang-sierraHack
  - clang-sierraHack-stdenv
  - digitalbitbox
  - gdata-sharp
  - linuxPackages.sch_cake
  - linuxPackages_4_14.sch_cake
  - linuxPackages_4_4.evdi
  - linuxPackages_4_4.sysdig
  - linuxPackages_hardkernel_4_14.bcc
  - linuxPackages_hardkernel_4_14.bpftrace
  - linuxPackages_hardkernel_4_14.can-isotp
  - linuxPackages_hardkernel_4_14.chipsec
  - linuxPackages_hardkernel_4_14.digimend
  - linuxPackages_hardkernel_4_14.evdi
  - linuxPackages_hardkernel_4_14.mba6x_bl
  - linuxPackages_hardkernel_4_14.nvidia_x11
  - linuxPackages_hardkernel_4_14.nvidiabl
  - linuxPackages_hardkernel_4_14.rtl8814au
  - linuxPackages_hardkernel_4_14.rtl8821au
  - linuxPackages_hardkernel_4_14.rtl8821ce
  - linuxPackages_hardkernel_4_14.rtlwifi_new
  - linuxPackages_hardkernel_4_14.sysdig
  - linuxPackages_hardkernel_4_14.vhba
  - linuxPackages_hardkernel_4_14.virtualbox
  - linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
  - linuxPackages_latest_hardened.sch_cake
  - linuxPackages_latest_xen_dom0.sch_cake
  - linuxPackages_latest_xen_dom0_hardened.sch_cake
  - linuxPackages_testing_hardened.sch_cake
  - linuxPackages_xen_dom0.sch_cake
  - linuxPackages_xen_dom0_hardened.sch_cake
  - muslCross
  - php72Packages-unit.php_excel
  - php72Packages-unit.v8
  - php72Packages-unit.v8js
  - php72Packages.php_excel
  - php72Packages.v8
  - php72Packages.v8js
  - php73Packages-unit.php_excel
  - php73Packages-unit.v8
  - php73Packages.php_excel
  - php73Packages.v8
  - php74Packages-unit.couchbase
  - php74Packages-unit.php_excel
  - php74Packages-unit.v8
  - php74Packages.couchbase
  - php74Packages.pcs
  - php74Packages.php_excel
  - php74Packages.v8
  - python27Packages.flitBuildHook
  - python37Packages.notify
  - python37Packages.pyblock
  - python38Packages.poezio
  - qes
  - telepathy-salut
  - telepathy_salut
  - torchPackages.lua-cjson
  - torchPackages.luaffifb

  1 package failed to build:
- rt

  11 package built:
- debian-devscripts (debian_devscripts)
  - ikiwiki
  - longview
  - perl528Packages.BytesRandomSecure
  - perl528Packages.CryptRandomSeed
  - perl528Packages.CryptRandomTESHA2
  - perl528Packages.CryptSSLeay
  - perl530Packages.BytesRandomSecure
  - perl530Packages.CryptRandomSeed
  - perl530Packages.CryptRandomTESHA2
  - perl530Packages.CryptSSLeay

RT is fixed in #83566.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83565
base-commit: 35fe837b62596114b54f324f959e368e2879762d
