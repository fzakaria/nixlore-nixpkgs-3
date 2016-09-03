From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update and refactor UT2004
Date: Sat, 03 Sep 2016 14:04:22 +0000
Message-ID: <18259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18259
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the game to the latest demo version and allow to use full game resources if available.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

With this one can build `ut2004Packages.ut2004 [ fullGame latestPatch ]` and play the full game. I have expressions for both the full game (for GOG version) and the latest patch but as per https://github.com/NixOS/nixpkgs/pull/10981 we don't want to include packages that require paid data files. I think of publishing them in a separate repo later along with several other packages like this.

Merging in several days unless someone spots a problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18259
base-commit: 358232f68abf341b731ef12b0e1febb40cf78808
