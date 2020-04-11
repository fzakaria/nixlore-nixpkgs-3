From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sat, 11 Apr 2020 22:54:57 +0000
Message-ID: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes #42592
based on #73149

###### Things done
packaged rasdaemon
wrote rasdaemon module
wrote rasdaemon module test

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/05rr2kjhn6dim1cfb1lbhxyjy5wj46pm-rasdaemon-0.6.6-21-gb4764d4	   99608016`
  - `/nix/store/kshci3w68i6w8wcs3s0zxm366id7c2i9-rasdaemon-0.6.6-21-gb4764d4-dev	   99675864`
  - `/nix/store/ni6m29zk553d32icvb090k512dg15yn1-rasdaemon-0.6.6-21-gb4764d4-man	       4280`
  - `/nix/store/ngya58z9dmkzwba4vw0jxgm039565yl9-rasdaemon-0.6.6-21-gb4764d4-inject	   34278856`
  - `/nix/store/p9xlqzy0sk1szk3rakxc8vlj8q16inqi-aer-inject-9bd5e2c	   32976656`
  - `/nix/store/kpkq3h16m9mblcs62ncwyq7ansmrl4xz-mce-inject-4cbe463	   32983512`
  - `/nix/store/hg0pjs961ha70s2pjhj9ssxxx21r4giz-vm-tools-5.10.30	   33091824`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Status

help wanted

- [x] the `rasdaemon` package and its module work
  - [x] accept DIMM labels lines as `rasdaemon.labels = " ";`
    - [ ] accept multiple inputs like `rasdaemon.labels.vendor = " ";` as well
  - [x] accept mainboard definition
- [x] testing (can't do so in a VM...)
  - [x] error injection
    - [x] `edac`, `aer`, `mce` error injection tools packaged
      - [x] test their functionality (can't test mce-inject on my AMD system)
    - [ ] `mce-test` packaging (translating [this](https://github.com/andikleen/mce-test/blob/master/doc/howto.txt#L55) to something that works with nix looks tricky)
      - [x] get the source and dependencies
        - [x] `vm-tools` and `mce-inject` packaged
    - [x] set up kernel with required configuration
      - [x] determine what config options are needed
        - aer-inject: "Requires a new Linux kernel with PCIE AER error injection patches."
          - TBD where to get those
        - mce-inject: "Requires a Linux 2.6.31+ kernel with CONFIG_X86_MCE_INJECT enabled and the mce-inject module loaded (if not built in)"
        - edac-inject: "CONFIG_EDAC_DEBUG and a running EDAC driver"
        - mce-test: at least: "a kernel with CONFIG_X86_MCE_INJECT and CONFIG_HWPOISON_INJECT and soft-offlining support"
  - [x] write nixos test
    - only for the module, no error injection (yet)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85039
base-commit: 848b4f463eb26a91dc15de8b6167a7d108c00e9e
