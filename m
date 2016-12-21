From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crystal: init at 0.20.3
Date: Wed, 21 Dec 2016 16:32:53 +0000
Message-ID: <21339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21339
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There is a package request requests the Crystal programming language #21247 .

This pr adds two packages:
crystal: the Crystal compiler
shards: dependency manager for Crystal language

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

All sample code provided by crystal is tested.
All sample code works except sdl related sample.
(~~I'm not sure if this is caused by my packaging~~
ok. It appears that it also do not work on archlinux, at least for me)
Edit: sdl issue for reference: crystal-lang/crystal#3678 

~~I will test these on other linux distro and i686 when I have time.~~ Done.
Tested on archlinux x86_64 and ubuntu 16.04 i386.

cc @mimadrid

All suggestions are welcomed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21339
base-commit: c38b4da9946b32267301ccf352731ed2d80cc2f6
