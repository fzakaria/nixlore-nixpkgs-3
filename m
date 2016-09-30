From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ibus: 1.5.13 -> 1.5.14
Date: Fri, 30 Sep 2016 01:40:24 +0000
Message-ID: <19094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19094
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update ibus to latest version.
release notes: https://github.com/ibus/ibus/releases/tag/1.5.14

This add a new emoji input mode, [details](https://fedoraproject.org/wiki/Changes/IBus_Emoji_Typing).

This also contains the following changes:
- added `nodePackages.emojione` (new dependency of ibus)
- added an `installCheck` to ibus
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19094
base-commit: 7e37d4bbf8d7a8d0812ccb80605242d8b6628555
