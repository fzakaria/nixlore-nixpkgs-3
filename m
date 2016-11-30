From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PATH in /var/lib/cups/cupsd.conf can become outdated
Date: Wed, 30 Nov 2016 03:45:30 +0000
Message-ID: <20806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20806
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the pre-start script for `cups`, we symlink the `cupsd.conf` template from the nix store into `/var/lib/cups/`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/printing/cupsd.nix#L308.

However, if changes are made to CUPS via the GUI -- for example, enabling network access -- this symlink is overwritten with a plain file.  And it contains a `SetEnv PATH` line with paths into the nix store.  This effectively freezes some version of the cups binaries into this config file, which is no longer managed by nix.

As a result, CUPS can break, e.g. when `nix-collect-garbage` deletes the referenced store paths.  For me, this meant nothing would print, and I started seeing this error in `journalctl -u cups`:

`Nov 29 21:50:56 alpha cupsd[1535]: gs: No such file or directory`

Manually editing `/var/lib/cups/cupsd.conf` to update the store paths on the `SetEnv PATH` line (while the `cups` systemd service was stopped) got printing working again for me.  I guess we could make the pre-start script do this (with a sed or something), but that seems kind of hacky ...

cc @abbradar; commit 4701747 seems especially relevant here.

## Technical details

* System: `17.03.git.4173f5d (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.03.git.4173f5d"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20806
