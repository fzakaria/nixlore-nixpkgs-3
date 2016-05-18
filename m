From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libuv: 1.9.0 -> 1.9.1, nodejs-4.3.1 -> 4.4.4, nodejs-5.11.0 -> 5.11.1
Date: Wed, 18 May 2016 18:04:09 +0000
Message-ID: <15543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15543
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

nodejs 6.2.0 upstream already uses the new libuv
Since the three node packages all depend on libuv and thus will be rebuilt, I figured it may be a good time to bump them aswell.

Tested execution of the respective binaries of all node versions and neovim.

Packages that fail to build for me: airfield (marked broken), groovebasin (needs pinning to node_0.10, I'll open a separate PR), ripple-rest (development frozen probably also needs older node) - I think all of these are unrelated to my changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15543
base-commit: bf9afccdfefeb4d7eddb43640cb6786492bf32bd
