From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Sun, 18 Oct 2015 16:18:18 +0000
Message-ID: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pile of changes adds three main things to NixOS:

1) Support network in initrd; possible use cases may be SSH (implemented here) or network root filesystem:
2) Support SSH in initrd via the new network support;
3) Support entering LUKS passphrase via SSH.

This calls for a flurry of changes:

1) Add new `mkinitcpio-nfs-utils` package from Arch, which provides a nice little utility for parsing `ip=` kernel parameter and setting up a connection;
2) Add a patch for `dropbear` to propagate `LD_LIBRARY_PATH` (needed for running things via SSH);
3) Add support for excluding paths from nuking via `nuke-references`; this adds a `perl` dependency to it;
4) Use (3) to remove workarounds from `stage-1` for when `$out` is nuked too;
6) Add a new hook for extra commands in `stage-1` named `postEarlyDeviceCommands`, called before `preLVMCommands` (where passphrase request occurs); it's used to initialize networking and start SSH server.
6) Add a new NixOS module which makes necessary changes to `initrd` to support networking and SSH; we may want some things moved into core `initrd` later, such as `mount devpts`;
7) Finally, add a wrapper around `cryptsetup` to `luksroot` which saves its arguments and allows one to call `cryptsetup` from another place simultaneously; when one succeeds, others (waiting for a passphrase which was already entered) are killed.

This allows one to encrypt root partition on a remote server and enter the passphrase via SSH, inspired by `dropbear_initrd_encrypt` AUR package in Arch Linux. When `cryptsetup` asks for a passphrase, you may log in via SSH, run `cryptsetup-askpass`, enter the phrase and startup will proceed automatically.

The main problem I see is that SSH private keys are stored unprotected in the Nix store, so this can be somewhat dangerous. Possible attack scenario is:

1) Gain access to read arbitrary files on the filesystem (with any user), steal SSH private keys;
2) Wait until server is rebooted; Intercept SSH connection with a proxy and record the passphrase;
3) Physically remove the drive (or get access to the raw partition via another means) and decrypt it.

This can be prevented if the keys are stored somewhere where regular users can't access them; any ideas how can we accomplish this?

cc @nckx (`dropbear` changes), @edolstra (`nuke-references` changes); I'm not sure who to ping w.r.t. `luksroot` changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10460
base-commit: 5c56b7e526db1865ffd5a3d5040774e308267132
