From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] totem: Add missing python3 dependencies for plugins
Date: Thu, 14 Apr 2016 20:22:15 +0000
Message-ID: <14702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14702
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---

Totem could not load its plugins because of missing python3 dependencies, and because libpeas was not built with python3 support.

I double-checked, and AFAICT there's no application using libpeas with python2 plugins.

/cc @lethalman @DamienCassou

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14702
base-commit: 358900674b9ecf85ef4add5fa36aa0eb94f76c36
