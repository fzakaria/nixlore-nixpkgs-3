From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] camlp5: fix install with ocaml 4.04
Date: Tue, 02 May 2017 15:56:57 +0000
Message-ID: <25442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25442
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As reported in #25367, camlp5 doesn't work with `ocamlPackages_latest`.
I managed, with the help of the author of the software, to track down the problem to the shrink phase, during installation. The problem was that bytecode executables were stripped.

This commit fixes the problem but there might be a bigger issue that bytecode executables are not detected as such and thus incorrectly stripped. So maybe a better fix is possible.

Maybe some OCaml expert can help here (cc @vbgl).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25442
base-commit: 436ece25b62353e5aa426242c2c796e94582071e
