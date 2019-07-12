From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `arcan` and `durden`
Date: Fri, 12 Jul 2019 04:33:29 +0000
Message-ID: <49626.c510740914@nixpkgs.nixlore.dev>
In-Reply-To: <49626@nixpkgs.nixlore.dev>
References: <49626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49626#issuecomment-510740914
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added [a draft package for Xarcan](https://github.com/gazally/nixpkgs/tree/arcan) and am typing this in Firefox running in an X server in a window on Arcan.

The package definition builds an executable called `Xarcan` and you can invoke it from a shell prompt in a Durden window to run it.  To run a second instance, use `Xarcan :1`.  To start an application or window manager in the X server from a shell prompt, set `DISPLAY` first as in `DISPLAY=:0 awesome`.  It doesn't automatically detect when its window size changes, but `xrandr` works.

The font path part of the derivation isn't right.  I made two attempts at making it work and left them both in the derivation. The code in `preConfigure` puts a font path into the configure flag provided for that purpose, but the resulting executable can't find the fonts. The other chunk of code in `postInstall` links fonts into the derivation, and that part gets the truetype fonts to work but not the bitmap fonts.  I'm happy to run `xterm -fa FreeMono` so I stopped there, but someone who knows more about X fonts than me should take a look.
