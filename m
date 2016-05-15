From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minetest-server module: fix executable path
Date: Sun, 15 May 2016 21:51:54 +0000
Message-ID: <15487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15487
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Right now the minetest does not build minetestserver, therefore this fix.

Actually building the minetestserver binary would be another solution, but it's a bit pointless unless someone actually writes a derivation that does so without building the client and including its dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15487
base-commit: 60740c8936ac9b81d59c4d30ef8e0051787a84bd
