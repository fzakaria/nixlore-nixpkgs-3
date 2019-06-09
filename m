From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Renaming zpool / dataset and back breaks boot under some circumstance
Date: Sun, 09 Jun 2019 20:09:56 +0000
Message-ID: <62908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62908
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed my root zpool and dataset using export-import-export for the zpool and zfs rename for the dataset. I forgot to do a nixos-rebuild switch after changing my configuration files to support the new configuration, so I renamed everything back.

This somehow broke my grub and I couldn't get back to the nixos grub menu.

Importing and exporting the zpool on the livecd seems to be what fixed the problem in the end, I don't know what's going on. I have not had time to make a reproducer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62908
