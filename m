From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build gtk2hs-buildtools with latest nixos-unstable
Date: Wed, 14 Sep 2016 16:02:53 +0000
Message-ID: <18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18586
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One of my personal packages uses gtk2hs and thus gtk2hs-buildtools and with the latest nixos-unstable channel I cannot build it.  Picking out the relevant lines among the others of my build (some may be elided because they are mixed in with the other things being built):
```
setupCompileFlags: -package-db=/tmp/nix-build-gtk2hs-buildtools-0.13.2.1.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-gtk2hs-buildtools-0.13.2.1.drv-0/Main.o )
Configuring gtk2hs-buildtools-0.13.2.1...
Setup: At least the following dependencies are missing:
Cabal >=1.24.0.0 && <1.25
builder for ‘/nix/store/fqwvkw0sffjdy93208cmzl2dnr2r55n6-gtk2hs-buildtools-0.13.2.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/f0ngf479q5nl18687djiplnl96s19ja6-glib-0.13.4.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/61f9y9hxxkqmnn5n7y9xk844rn9c76li-gtk-0.14.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wxwkzb8f3cqh8fa4kc846zcwc6nbdq75-gtkmenu-0.1.0.0.drv’: 1 dependencies couldn't be built
```
This seems related to the recent commit 7619f88eb850b4e4b2fc551665cef53839041d43  from @peti as it doesn't appear that the override was moved anywhere else (at least within the channel update).
### Steps to reproduce

I was running an update of my NixOS system with a package that depends on gtk2hs enabled:
```
sudo nixos-rebuild switch --upgrade
```
## Technical details
- System: NixOS  16.09pre90254.6b20d5b (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: "17.03pre91207.2b0eace"

This happens on trying to update to:
```
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-17.03pre91207.2b0eace//nixexprs.tar.xz’...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18586
