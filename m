From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.03] nixos/parsoid: fix service by reinstating nodePackages.parsoid
Date: Tue, 25 Feb 2020 13:40:59 +0000
Message-ID: <81022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81022
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #80998. The `node2nix` run resulted in quite a bit of updated node packages. ~Should I split this in separate commit?~(done) Try to pick out only changes needed for adding parsoid?

cc @Mic92 

----

Fixes `services.parsoid` (MediaWiki [VisualEditor](https://www.mediawiki.org/wiki/Extension:VisualEditor) backend) which does not work at least since 2b8cde0ce25b4f35fce23c9ad388b3726d285d0b. Also enables systemd sandboxing, namely `DynamicUser` instead of using `nobody` which is a bad thing according to #55370.

###### Motivation for this change

The nixos/parsoid module is currently broken because it referes to nonexistent package:
```
error: attribute 'parsoid-git://github.com/abbradar/parsoid#stable' missing, at /nix/store/kyf94wnik8sx13csarz8cjajgw1jaswb-source/nixos/modules/services/misc/parsoid.nix:9:13
```

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux) 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81022
base-commit: f823335caa86efc96f53f1ba044e4d1a4e83e331
