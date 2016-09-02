From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Fri, 02 Sep 2016 14:30:05 +0000
Message-ID: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes a non-fatal error in KDE 5 startup. It is also upstream's recommended way to start D-Bus. When kdbus is ready, it will be the only way to start session busses.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Thanks to @peterhoeg for the implementation!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18222
base-commit: 3df000ade9e40e1c36d5d5533224cee18979ee4e
