From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg package set does not allow proper overriding of its elements
Date: Fri, 25 Dec 2015 01:45:57 +0000
Message-ID: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to change pkgs.xkeyboard_config via overrideDerivation but noticed that internally, pkgs.xkeyboard_config is just an assignment from xorg.xkeyboardconfig.
This is a problem because sub-components of xorg like setxkbmap use the xorg set directly.
When modifying pkgs.xkeyboard_config with overrideDerivation I end up with the following scenario:

All global packages like display managers or the xserver.nix file use the pkgs.xkeyboard_config derivation and link against that.
All internal xorg packages like setxkbmap use the xorg internal derivation (pre pkgs.xkeyboard_config = xorg.xkeyboardconfig assignment) which cannot be modified by the overrideDerivation thus leading to two separate xkeyboard_config versions being in use at the same time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11944
