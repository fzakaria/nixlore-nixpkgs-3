From: "arizonahanson" <arizonahanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-utils: restore `beforePlugins` option
Date: Wed, 06 May 2020 18:23:23 +0000
Message-ID: <87127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87127
X-GitHub-Login: arizonahanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some plugins require configuration before the plugin definition
###### Motivation for this change
my vim setup was broken when the `beforePlugins` option was removed, which allowed me to configure plugins that needed variables set before the plugin is loaded, like ALE.

###### Things done
restored the `buildPlugins` option, and put it to use in the rc file before the plugin definitions.  tested that this worked on my system by building with `nixos-rebuild switch -I nixpkgs=...`

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87127
base-commit: abdeb15bafe0cba62ff37442820a3c3fbd69e6bf
