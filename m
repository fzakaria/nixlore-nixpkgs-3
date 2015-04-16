From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Plex Media Server
Date: Thu, 16 Apr 2015 18:54:34 +0000
Message-ID: <7418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7418
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a package and module for Plex Media Server, an application for managing media collections across multiple devices.

This is a bit of a tricky application, as it stores some databases and other mutable files alongside some binaries and other immutable files in a directory under `/usr/lib/plexmediaserver/Resources`.

My current solution to this problem is to rename the `Resources` folder to `base-resources` on install and replace the original `Resources` folder with a symlink to `/var/lib/plex/Resources`. Then, in the systemd service, I set the `ExecStartPre` command to copy the files from `base-resources` to `/var/lib/Resources` if the latter directory is not present. This fixes the issue and, thus, Plex works properly on NixOS.

The potential issue here is that if, in the future, the some of the executables in the `Resources` directory need to be updated, we will have no suitable mechanism in place to do so. One option is to keep the immutable files in the Nix store and only keep the mutable ones in `/var/`, but unfortunately, I don't know of a very reliable way to determine which files are mutable and which aren't.

I would greatly appreciate feedback on this issue, as I'm a bit new here and I feel like there could be something I am missing that might solve this problem. Thanks. :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7418
base-commit: d8cd5d34aeae52487f304844b2f46cdb87c942c1
