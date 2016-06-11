From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update node packages
Date: Sat, 11 Jun 2016 00:08:59 +0000
Message-ID: <16137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16137
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I needed `svgo`, but as a nice bonus after regeneration `parsoid` could be used with default node, too. To be honest I was very surprised that npm2nix works properly because I considered it broken for some time (I remember I tried to regenerate packages already and got a flurry of errors). We haven't regenerated packages for a very long time and instead manually fixed `node-packages-generated.nix`; this is very good news, I think!
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

npm2nix with https://github.com/NixOS/npm2nix/pull/42 applied is needed to generate this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16137
base-commit: 862c160e29afbdc0a989e77b40aee0f7b815ecfe
