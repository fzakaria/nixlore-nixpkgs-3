From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-terminal fails to start (nixos-unstable)
Date: Fri, 02 Sep 2016 06:25:56 +0000
Message-ID: <18204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18204
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I cannot start xfce4-terminal anymore. After running a `git bisect`, I believe the incriminating commit to be d020caa.

When called from xmonad via dmenu, xfce4-terminal fails silently.

When called from xterm, it outputs:
`xfce4-terminal: symbol lookup error: /run/opengl-driver/lib/libEGL.so.1: undefined symbol: wl_proxy_marshaled_constructor_versioned`

I'm not quite sure what to do to describe this more. It might have to do with what happened around here:
https://github.com/NixOS/nixpkgs/tree/d020caa5b2eca90ea051403fbb4c52b99ee071b9/pkgs/desktops/xfce/core

People of interest: @vcunat @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18204
