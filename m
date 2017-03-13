From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinc service: host names from /etc/hosts don't work when chroot is used
Date: Mon, 13 Mar 2017 18:09:04 +0000
Message-ID: <23853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23853
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The nixos tinc service](https://github.com/NixOS/nixpkgs/blob/b4d1d37b22c056d89456ff8ef3697b3bd6aa9225/nixos/modules/services/networking/tinc.nix) defines `chroot = true` as a default, but according to [mailing list reply from the tinc author](https://www.tinc-vpn.org/pipermail/tinc/2017-March/004794.html), host names from `/etc/hosts` (which especially `nixops` relies on) don't work by default in chroot because tinc can't see `/etc/hosts`.

The solution is to place a copy of `/etc/hosts` in the chroot dir when `chroot = true` is used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23853
