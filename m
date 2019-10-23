From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim update.py: allow different in and out files
Date: Wed, 23 Oct 2019 10:12:28 +0000
Message-ID: <71798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71798
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change
I've got some extra vim plugins in my nixpkgs fork (that I haven't upstreamed for different reasons, not fixed, personal etc). When rebasing it often generates conflicts, so I end up using upstream generated.nix and at the end of the rebase call ./pkgs/misc/vim-plugins/update.py .
It can be boring to do so I would like to move this kind of personal list to an overlay.
I modified ./pkgs/misc/vim-plugins/update.py to accept optional input list and output file.
For instance
`./pkgs/misc/vim-plugins/update.py -i ~/dotfiles/config/nixpkgs/overlays/vim-plugins-names  -o toto.nix`

One issue is that I am not sure how to import these in my overlay. It would be nice if generated.nix could be implemented as an overlay so that the same update.py can generate code for nixpkgs and user overlays.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71798
base-commit: b36d0a533e3acf5258097a7a8c2dbe1dc17d7da5
