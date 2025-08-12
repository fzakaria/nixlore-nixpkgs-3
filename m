From: "mxvce" <mxvce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Tue, 12 Aug 2025 01:55:07 +0000
Message-ID: <19629.c3177431290@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-3177431290
X-GitHub-Login: mxvce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with `localectl` as well. The workaroud I found is that here [https://wiki.nixos.org/wiki/Keyboard_Layout_Customization#Advanced](url) it's descibed that you can use `$(nix-build --no-out-link '<nixpkgs>' -A xorg.xkeyboardconfig)/etc/X11/xkb/` in order to cd to `/etc/X11/xdb/` and as per [https://wiki.archlinux.org/title/Xorg/Keyboard_configuration#Setting_keyboard_layout](url) you can search in `/usr/share/X11/xkb/rules/base.lst` or in case of nix `$(nix-build --no-out-link '<nixpkgs>' -A xorg.xkeyboardconfig)/etc/X11/xkb/rules/base.lst` since all the outputs of the `localectl list-x11-keymap-*` commands are in `base.lst` file anyways
