From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Tue, 20 Aug 2019 23:43:29 +0000
Message-ID: <47764.c523237183@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-523237183
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing... it is really needed to build all the gnome packages from source when using services.xserver.extraLayouts ?

We are already trying to reduce the number of rebuilds by not overriding xkb directly, however xorgserver, setxkbmap, xkbcomp, ckbcomp and xkbvalidate *must* be overriden.

It seems the problem is gdm and mutter depends on xorgserver.
Perhaps we could pass xkbcomp to the X server without reconfiguring the build but it seems unlikely.

> Update: I fixed the human-friendly name issue in this commit... dasj19@87ec211

Oh, right: that broke when xkb dropped intltool. Could you make a PR?

> however I'm still trying to get it working in gnome.

I'll try it too as soon as I have some spare time; I should also look into other DEs as well. I know it, at least, works in XFCE.
