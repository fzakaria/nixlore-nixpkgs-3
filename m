From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] php.buildPecl: Make it possible for PECLs to depend on other PECLs, fix apcu_bc and couchbase
Date: Sat, 02 May 2020 21:42:37 +0000
Message-ID: <86614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86614
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
- Some PECLs depend on other PECLs and, like internal PHP extension dependencies, need to be loaded in the correct order. This makes this possible by adding the argument `peclDeps` to `buildPecl`, which adds the extension to `buildInputs` and is treated the same way as
`internalDeps` when the extension config is generated.

- Fix an issue brought up in #86463, where the `apcu_bc` extension isn't loaded correctly since it produces a `.so` with a different name than the extension name. Also, the `apcu` extension has to be loaded and loaded prior to loading this extension.

- The `couchbase` extension depends on the `igbinary` PECL which needs to be loaded and loaded prior to it. It also seems like the `pcs` extension isn't actually needed - it at least builds and loads without it. Since the `pcs` extension dependency was the reason `couchbase` didn't build on
PHP 7.4 it now does. I don't have any couchbase testing setup, though, so I can't verify that the extension _really_ works - if anyone does, help with testing would be greatly appreciated.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/86614
base-commit: d373d80b1207d52621961b16aa4a3438e4f98167
