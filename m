From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XDG_DATA_DIRS not set on non-nixos linux installation
Date: Thu, 30 Jan 2020 08:10:09 +0000
Message-ID: <78822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78822
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The environment variable XDG_DATA_DIRS is not set with the file I put in .profile, resulting in app not appearing on the list of app and missing icon (I manage my icon with nix)

**To Reproduce**
1. Make a clean install of nix on non-nixos linux (used ubuntu with kubuntu-desktop)
2. Be sure to add what the installer asked in the .profile
3. install an app, for exemple firefox and uninstall the default installed one if any.
4. Disconnect/reconnect. The icon is missing in the app launcher, but it can be launched from the command line.

**Expected behavior**
Have the icon appear on the desktop. It can be done by adding export XDG_DATA_DIRS="$NIX_LINK/share:$XDG_DATA_DIRS" to the .profile file.

**Metadata**
Can't. Currently behind a proxy, and nix doesn't work when behind a proxy and proxy variable are set on a non-super user variable. Nix is not configured for the super user (this is tempory situation time I figure why nixos don't work with my screen)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78822
