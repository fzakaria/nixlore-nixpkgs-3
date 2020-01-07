From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/corerad: init
Date: Tue, 07 Jan 2020 19:00:33 +0000
Message-ID: <77252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Now that CoreRAD is packaged (#76825), I'd like to add a proper NixOS module for it. At the moment the project is in alpha and I haven't stabilized the config, so this module expects a raw CoreRAD TOML configuration. In the future I would be interested in making the config more idiomatic, but it seems that various other projects do this with varying levels of support as well.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Here's some tidied up test output showing that things seem to work: https://gist.github.com/mdlayher/183eaf50f9167e1061074c43508f9132.

###### Notify maintainers

I'm the sole maintainer for this, so I'll tag folks who helped out on my previous packaging PR: https://github.com/NixOS/nixpkgs/pull/76825.

cc @danderson @jonringer @filalex77

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77252
base-commit: 1177bce848ae759a1fcc9afc2e135adaf41a092a
