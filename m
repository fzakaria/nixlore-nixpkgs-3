From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Purer extensions interface for Nemo
Date: Wed, 22 Jan 2020 21:31:05 +0000
Message-ID: <78327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78327
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So installed extensions I guess will get linked at `/run/current-system/sw/lib/nemo/extensions-3.0` and NixOS will link things at `lib`.

It's very popularized within nixos to patch file managers with extensions like
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/core/thunar/thunarx_plugins_directory.patch

so we can set which directory to load extensions from via an environment variable.
And as you've mentioned, we'd use the `symlinkJoin` wrapper 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/core/thunar/wrapper.nix

and some glue in the nixos module
https://github.com/NixOS/nixpkgs/blob/a65f338ccbd679c1d9f6886d17758d99c80cd938/nixos/modules/services/x11/desktop-managers/xfce.nix#L45

_Originally posted by @worldofpeace in https://github.com/NixOS/nixpkgs/pull/77979_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78327
