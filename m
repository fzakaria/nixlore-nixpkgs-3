From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Improving ati_unfree support
Date: Sat, 06 Sep 2014 11:59:38 +0000
Message-ID: <3989.c54710322@nixpkgs.nixlore.dev>
In-Reply-To: <3989@nixpkgs.nixlore.dev>
References: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989#issuecomment-54710322
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the following impure symlinks are required for 3d rendering (have to restart display-manager for them to take effect):

```
ln -s /run/opengl-driver/lib/dri /usr/X11R6/lib64/modules/
ln -s /run/opengl-driver-32/lib/dri /usr/X11R6/lib/modules/
```

Nixpkgs patch for impure steam support: http://pastebin.com/7fCgkVq9

As far as I know, the issue is with the $out/lib/fglrx-libGL.so.1.2 file, a grep reveals that it searches in these locations (amongst many other impure locations) for the fglrx_dri.so file, however my attempts with patchelf to fix this didn't succeed. Any input would be great. :)

See line 359 of [the gentoo ebuild](http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/x11-drivers/ati-drivers/ati-drivers-14.4_p1.ebuild?view=markup) for more info.
