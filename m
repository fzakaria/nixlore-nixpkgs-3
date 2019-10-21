From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vte: enable compiling with musl
Date: Mon, 21 Oct 2019 19:35:04 +0000
Message-ID: <71577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71577
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables VTE to be compiled with `pkgsMusl`.

VTE requires a small patch to be compiled with musl.

This has been upstreamed, but there appears to be some resistance to support enabling builds with musl:
https://gitlab.gnome.org/GNOME/vte/issues/72

###### Motivation for this change

This is for https://github.com/nh2/static-haskell-nix/issues/50.  I'd like to get VTE compiling with musl, and eventually compiling statically.

You can test this like the following:
```console
$ nix-build -A pkgsMusl.vte
...
/nix/store/4bbyrrnbildrs9807jcwpl544m0jc26h-vte-0.58.2
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nh2 @domenkozar @matthewbauer @astsmtl @antono @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71577
base-commit: 33cb21574be025f7782faf7315c6647025e02c39
