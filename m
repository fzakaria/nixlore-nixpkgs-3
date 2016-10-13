From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] WIP: rewrite hardening in plain nix
Date: Thu, 13 Oct 2016 12:51:02 +0000
Message-ID: <19512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19512
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Doing it in nix makes it more lazy.

See commit messages for more details

Fixes #18995 

**This PR is not ready to merge.**
I post it to get feedback on the changes.
### TODO:
- [ ] Add hardening for other cc derivations
- [ ] Handle pie hardening (probably via `.spec` file for gcc, sadly unsupported on clang)
- [x] Make `all` flag more efficient (see https://github.com/NixOS/nixpkgs/commit/4bf0576a75fce51d0d52b7513e117d7f7a353dd0 for details) 

CC @fpletz @globin  
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19512
base-commit: ffa65afdcd67a89f4b7f8f309e3dcc8a80ed98aa
