From: "dv-blk" <dv-blk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver/awesome buggy video output when changing resolution of screen
Date: Tue, 19 Dec 2017 06:59:31 +0000
Message-ID: <30502.c352656880@nixpkgs.nixlore.dev>
In-Reply-To: <30502@nixpkgs.nixlore.dev>
References: <30502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30502#issuecomment-352656880
X-GitHub-Login: dv-blk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By simply using xrandr to change resolution I can also reproduce this wrapping behaviour.

Some details:
- bspwm or xmonad 
- xrandr 1.5,  xorg 1.19.5 or with `xorg.abiCompat = "1.18";`
- intel display drivers i915
- slim or sddm (i think this happened with sddm too)
- nixos updated as of yesterday

This too doesn't happen on arch using the same computer, same version of xrandr, X 1.19.4
