From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epstool: add new pacakge at version 3.08
Date: Sat, 30 Dec 2017 02:42:04 +0000
Message-ID: <22282.rc159115431@nixpkgs.nixlore.dev>
In-Reply-To: <22282.patch.b9e3d24e5f29@nixpkgs.nixlore.dev>
References: <22282@nixpkgs.nixlore.dev> <22282.patch.b9e3d24e5f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22282#discussion_r159115431
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/epstool/epstool.patch b/pkgs/applications/graphics/epstool/epstool.patch
> @@ -0,0 +1,76 @@
> [...]
> +-CCAUX=gcc
> +-CC=gcc
> ++CCAUX=$(CC)
> + LFLAGS=$(PLINK) $(LIBPNGLIBS) $(GTKLIBS)
> +-CLINK=gcc $(LDFLAGS)
> +-LINK=gcc $(LDFLAGS)
> ++CLINK=$(CC) $(LDFLAGS)
> ++LINK=$(CC) $(LDFLAGS)

It would be better to just run `substituteInPlace src/os2.mak --replace gcc cc`.
