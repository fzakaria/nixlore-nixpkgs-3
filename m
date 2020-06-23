From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] systemd: patch to build on musl
Date: Tue, 23 Jun 2020 19:27:37 +0000
Message-ID: <37715.c648371210@nixpkgs.nixlore.dev>
In-Reply-To: <37715@nixpkgs.nixlore.dev>
References: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715#issuecomment-648371210
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe there could be a libsystemd/libudev alternative so that more musl packages can be built at least. – @Mic92
> 
> For packages only using libudev and not libsystemd, there is eudev ([project page](https://wiki.gentoo.org/wiki/Project:Eudev)), the Gentoo fork of udev which is already in nixpkgs. Maybe it can be used as a drop-in for systemd-udev. The Gentoo wiki (almost?) suggests this ([wiki.gentoo.org/wiki/Eudev#Migrating_from_udev_to_eudev](https://wiki.gentoo.org/wiki/Eudev#Migrating_from_udev_to_eudev)), but it is unclear whether it's outdated.
> 
> From the above linked project page:
> 
> > In specific it tries to avoid glibc-specific functions and gcc-specific constructs by sticking to C99 while tracking closely the systemd-udev developments.
> 
> @arianvp you said
> 
> > @Mic92 both `libudev` and `libsystemd` can be built statically I recently discovered. So they'll probably (hopefully) also be more friendly to build with musl?
> 
> Can they be built statically with musl or only glibc?

It might be worth to set `libudev = eudev` on in nixpkgs for musl than.
