From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] syncthing: 0.12.19 -> 0.12.21 + nixos module user support
Date: Wed, 06 Apr 2016 06:59:50 +0000
Message-ID: <14489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14489
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
# More

This patch only applies against master due to changes merged recently.

We are basically doing a few things in this, which I can of course break up in case people feel that makes sense:
1. Upgrade to 0.12.21
2. Add syncthing-inotify (init at 0.6.8)
3. Changes to the NixOS module to allow specifying:
   1. If syncthing should run as a system service, and
   2. If we should be using inotify
4. A stub package for syncthing 0.12 as the upcoming 0.13 will again change the protocol.
5. User services for both syncthing and syncthing-inotify so they will run for normal users on a multi-user machine.

Defaults have been set, so that behaviour is the same as before, so there should be no surprises.

Cherrypicking along with `7c8c578` makes it run against `nixos-unstable`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14489
base-commit: 8eaa5fb824c8d86261800a28e664e326620aa90b
