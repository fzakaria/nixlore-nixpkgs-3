From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-sis broken
Date: Sun, 18 Nov 2012 19:10:28 +0000
Message-ID: <188.c10489944@nixpkgs.nixlore.dev>
In-Reply-To: <188@nixpkgs.nixlore.dev>
References: <188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188#issuecomment-10489944
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Nov 18, 2012 at 11:07:20AM -0800, Alexander Foremny wrote:

> I just noticed that the `xf86-video-sis` package is broken due to a relocation of the file `pixman.h` which is now in `${pixman}/include/pixman-1/pixman.h` instead of `${pixman}/include/pixman.h`.
>
> I was able to fix the build by adding the environment variable
>
> ```
> XORG_CFLAGS="-I${xorgserver}/include/xorg -I${pixman}/include/pixman-1"
> ```
>
> to the xf86videosis attribute set in `<nixpkgs>/pkgs/servers/x11/xorg/default.nix`, however I feel that this is not really a solution but rather a work-around.
>
> I hope this proves useful in resolving the issue because I'd be very interested in seeing how to fix this the right way.

The same happens with openchrome; I wnated to commit a fix for it. Other video
drivers have the same fix, in overrides.nix in that same directory; check there
how trivial it is to get that fixed.

Regards,
Lluís.
