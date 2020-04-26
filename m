From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claws-mail: add the litehtml_viewer plugin
Date: Sun, 26 Apr 2020 00:16:21 +0000
Message-ID: <86030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86030
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Claws Mail fancy (webkit) plugin has been deprecated for security reasons, but there's a new [litehtml](http://www.litehtml.com/)-based HTML viewer plugin to take its place (as of Claws 3.17.4).  This PR adds support for that plugin.  All that's needed is the addition of the gumbo HTML parser (dependency of litehtml).  The Claws release tarball includes a copy of litehtml, for better or for worse; litehtml isn't in Nixpkgs yet but maybe we should package it ourselves and de-embed Claws's copy.

I've tested this out myself and it renders HTML emails fine for me.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - The closure size for claws-mail goes from 1222376408 bytes to 1223641328 bytes (+1.21MiB).
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86030
base-commit: ddfa22167019726c015a5638e815d028031162e8
