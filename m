From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] munin: add version 2.999.3 and reworked service
Date: Sun, 30 Oct 2016 21:47:48 +0000
Message-ID: <20006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20006
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Munin v3 has nice web interface, so let's package it ahead of it's official release.

I've developed and tested this against 16.03 and 16.09 branches.

I've chosen to create separate package and module, because:
- I didn't like the plugin patching mechanism (it's nice that plugins can be standalone, but not very useful in presence of `munin-run`)
- new munin supports more command-line options, which I'd like to use
- new `munin-httpd` service would be inapplicable to old munin (but old `munin-node` should be compatible with new munin)
- self-monitored munin can be started with only `services.munin.enable = true;`

TODOs:
- [ ] add doc about basic munin-ng setup
- [ ] add example of nginx caching dynamically generated graphs
- [ ] find out if there are better alternatives to managing `PERL5LIB` other than via hack-like `makeFullPerlPath`
- [ ] get rid of munin package double rebuild (once with plugins and once without)
- [ ] revert `nixos/modules/services/monitoring/munin.nix`, I don't want to change existing expression
- [ ] remove `HTTPServerSimpleCGI`, update `HTTPServerSimple` instead (this will require to check dependent packages)
- [ ] find out why line `sed -i 's|\\\\l||g' lib/Munin/Master/Graph.pm` is necessary for graph generation (maybe we should update rrdtool?)
- [ ] test against `unstable`
- [ ] add `contrib` plugin suite (as requested in https://github.com/NixOS/nixpkgs/issues/17895)
- [ ] add an option to runtime disable plugins
- [ ] make default plugins error-less (currently they spam into journald)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

ping @domenkozar , feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20006
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
