From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] btrbk: fix SSH filter script; clean up build inputs
Date: Mon, 09 Apr 2018 21:02:04 +0000
Message-ID: <38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38660
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The included `ssh_filter_btrbk.sh` script needs some adjustment to run on NixOS, namely removing the `PATH` declaration and replacing calls to `logger` with an absolute path.

~~Also, `asciidoc-full` is a huge derivation; the man pages and documentation can be generated with separate `asciidoc` and `libxslt` inputs, which is a much smaller and faster process.~~

`asciidoc` and `makeWrapper` are moved to `nativeBuildInputs` as these aren't runtime dependencies.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38660
base-commit: 1034aa8e9cb88dc21e5ab646f2e72a45a9294038
