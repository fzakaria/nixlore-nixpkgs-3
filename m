From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPlugins: generated.nix as an overlay
Date: Mon, 30 Mar 2020 20:55:31 +0000
Message-ID: <83809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83809
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let update.py generates generated.nix as an overlay.
This should help maintaining vim-plugins outside of nixpkgs.

I have several additionnal vim plugins in my nixpkgs checkout that often cause problems when rebasing. Thus I want to maintain these vim plugins in an overlay.
I use `	~/nixpkgs/pkgs/misc/vim-plugins/update.py -i config/nixpkgs/overlays/vim-plugins/vim-plugin-names -o config/nixpkgs/overlays/vim-plugins/generated.nix`

with config/nixpkgs/overlays/vim-plugins.nix
```
self: super:
rec {

  inherit (super.vimUtils.override {inherit (super) vim;}) buildVimPluginFrom2Nix;

  generated = super.callPackage ./vim-plugins/generated.nix { 
    inherit buildVimPluginFrom2Nix;
  };
  vimPlugins = super.vimPlugins.extend( generated );
}
```
for some reason aliases stop working.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/83809
base-commit: ce0cabb49d5bd4f4afca3ec040888f3bd65bb42a
