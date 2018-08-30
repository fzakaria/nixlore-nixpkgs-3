From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: split utilities to a bin output
Date: Thu, 30 Aug 2018 19:15:15 +0000
Message-ID: <42193.c417435118@nixpkgs.nixlore.dev>
In-Reply-To: <42193@nixpkgs.nixlore.dev>
References: <42193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42193#issuecomment-417435118
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @vcunat! But doesn't this mean that all the existing references to `libinput` need to be changed to `libinput.out`? Here's the list, I think:

- applications/window-managers/orbment/default.nix
- applications/window-managers/sway/default.nix
- applications/window-managers/velox/swc.nix
- applications/window-managers/weston/default.nix
- desktops/enlightenment/efl.nix
- desktops/gnome-3/core/mutter/default.nix
- desktops/plasma-5/kwin/default.nix
- development/libraries/qt-5/modules/qtbase.nix
- development/libraries/wlc/default.nix
- development/libraries/wlroots/default.nix
- servers/x11/xorg/overrides.nix

`tools/inputmethods/libinput-gestures/default.nix` is an interesting case because it actually wants the binaries, so it doesn't need to change.
