From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Sat, 10 Feb 2018 23:49:03 +0000
Message-ID: <34796.c364705758@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-364705758
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Thanks for the pointer to #672.

> I'm more in favor of the Gentoo way of solving this, require the user to explicitly ack the PUEL (via ACCEPT_LICENSE configuration in this case), and then just allowing it to build.

This would definitely work for me. 

Although, it does seem somewhat silly that the `nixpkgs.config.virtualbox.enableExtensionPack` flag wouldn't imply acceptance of the PUEL.  I can't think of a time when I would want `nixpkgs.config.virtualbox.enableExtensionPack` to be `true` but I don't want to accept the PUEL.

> As we don't build unfree packages on Hydra, this would still mean each user will download their own copy, and we don't redistribute the binaries.

This also works for me.

However, would it be possible to do something similar to Arch Linux, where Virtualbox with the extension pack is a completely separate package?  There could be a `virtualbox-with-extension-pack` package that takes the normal `virtualbox` package as input, and [runs the command](https://aur.archlinux.org/cgit/aur.git/tree/virtualbox-ext-oracle.install?h=virtualbox-ext-oracle#n2) to install the extension pack.  This would produce a `virtualbox-with-extension-pack` package very similar to the `virtualbox` package, just with the extension pack installed.  This would allow the user to download a binary version of the Virtualbox package.

I'm not sure if this is possible with nix, though.
