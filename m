From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install ignores command line flags depending on order
Date: Sun, 03 Sep 2017 00:49:17 +0000
Message-ID: <28913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28913
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to run from a live CD: `nixos-install --chroot --root /mnt/nixos` to chroot into an existing nixos installation, as described in [here](https://nixos.org/nix-dev/2014-December/015248.html).

It complained `installation not finished; cannot chroot into installation directory`.

After some code reading I figured that this is because the order of command line flags matters: There is a `break` in [this code](https://github.com/NixOS/nixpkgs/blob/eef209569f7fa735ee45f0d37f2694bfe9c7aa0b/nixos/modules/installer/tools/nixos-install.sh#L60-L65) that ignores all arguments past `--chroot`.

Running `nixos-install --root /mnt/nixos --chroot` instead (with `--chroot` being the _last_ argument) works.

I suspect that `break` is wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28913
