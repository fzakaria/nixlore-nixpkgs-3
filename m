From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should X really be coupled so tightly with xdg?
Date: Thu, 21 Mar 2019 01:47:17 +0000
Message-ID: <57999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57999
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently X pulls in a lot of xdg related stuff, e.g [here](https://github.com/NixOS/nixpkgs/blob/9fde998552f8eeb13f238b4133a667c76d5b1c65/nixos/modules/services/x11/xserver.nix#L631) and [here](https://github.com/NixOS/nixpkgs/blob/9fde998552f8eeb13f238b4133a667c76d5b1c65/nixos/modules/services/x11/xserver.nix#L638). While most people will want this, X can be used quite happily without these. Should all of this really get pulled in by services.xserver.enable ?

I suggest moving this behind an option, which will then get enabled by actual desktop environments (gnome, kde, etc.) but not by e.g. mere window managers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57999
