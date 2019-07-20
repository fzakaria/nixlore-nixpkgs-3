From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 20 Jul 2019 23:20:28 +0000
Message-ID: <47764.c513506085@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-513506085
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I carefully tested the components of an xkb keymap and everything does work. I also documented in the NixOS manual how to use `xserver.extraLayouts` with two examples and linked the usual references.

There is a minor inconvenience: once a custom keycodes, geometry, types or compat file is installed it's currently not possibile to enable it from configuration.nix and the default xkb rules (obviously) will not select it; `setxkbmap -keycodes` etc. does work, though.
Unfortunately the Xorg server does not support `-xkbmap` anymore. Looking for some alternative I have
found in the [documentation](https://www.x.org/releases/X11R7.5/doc/input/XKB-Config.html) options like `XkbKeycodes`, that I tried, but they don't seem to work.
