From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-modules/generic: add missing PATHs to GOPATH when using nix-shell
Date: Sun, 28 May 2017 11:39:33 +0000
Message-ID: <26176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26176
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
using `nix-shell` for hacking on my go project is nice but after hours of debugging i found that two GOPATHS would always be missing:

- PWD
- extraSrcPaths

this PR fixes it by adding both into GOPATH when using `nix-shell`.

i've tested it with `nixcloud-backend` and it works nicely. also, using `nix-build` instead of `nix-shell` is not affected from this change at all.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26176
base-commit: d0f2361bc1ffdff631fc7ebb9c2ec1b08b135898
