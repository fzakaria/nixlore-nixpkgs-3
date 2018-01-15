From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Mon, 15 Jan 2018 14:24:58 +0000
Message-ID: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix build by updating rstudio version.

Old version of rstudio fails to build on current nixpkgs master because it do not support new version of boost. (https://github.com/rstudio/rstudio/issues/1897)

###### Things done

1. remove openssl patch. Because the issue have been fixed by upstream
2. change `fetchurl` to `fetchFromGitHub` (#32997)
3. update the version of `rstudio`, `rmarkdown` and `rsconnect`.

cc maintainers @ehmry @changlinli @ciil

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33901
base-commit: 1cfdc9841052bb06df1c0fa303677bcc02183d03
