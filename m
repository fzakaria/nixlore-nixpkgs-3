From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EFI System Partition Automount hangs
Date: Mon, 28 Apr 2014 15:26:18 +0000
Message-ID: <2434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2434
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an EFI system, if you don't have an fstab entry for `/boot` systemd will generate an automount for it based on the ESP the bootloader said it was booted from (see `SYSTEMD-EFI-BOOT-GENERATOR(8)`). After switching to `14.04`, the automount hangs. Curiously, `systemctl status boot.mount` shows `Apr 28 11:18:01 nixos systemd[1]: Dependency failed for EFI System Partition.` but all of the dependencies visible with `systemctl list-dependencies boot.mount` have started fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2434
