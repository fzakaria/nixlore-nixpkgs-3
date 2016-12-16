From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fiddle LD_LIBRARY_PATH to include GDAL
Date: Fri, 16 Dec 2016 15:16:41 +0000
Message-ID: <21207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21207
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
GRASS commands like `r.sun` that use GDAL don't work because they can't `dlopen` one or more GDAL libraries.
If I `export LD_LIBRARY_PATH="${LD_LIBRARY_PATH}:/nix/store/"*gdal*(:d)/lib` after starting grass then it works (using the zsh fancy glob).
This seems like the consistent way of doing that change.

There may be a better equivalent change which touches the source so that it refers to the absolute library path in `dlopen` instead?
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21207
base-commit: f97bfcec9991d45a95398c29c038b416f54da9f2
