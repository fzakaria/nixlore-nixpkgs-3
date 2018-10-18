From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network shares are not always mounted by GVFS
Date: Thu, 18 Oct 2018 14:12:21 +0000
Message-ID: <48665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48665
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When first logging into gnome and browsing an sftp file share in nautilus, that file share should be mounted under "/run/user/1000/gvfs/", but it is not.
If I then disconnect from all network shares in nautilus and run "systemctl --user stop gvfs-daemon.service" and reconnect to a file share, the folder "/run/user/1000/gvfs/" is now populated, and GVFS works as expected.


### Steps to reproduce
Log in to a Gnome session using GDM.
Connect to an SFTP share in nautilus.
Observe the folder "/run/user/1000/gvfs/" is empty.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.892.c06f5302f63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48665
