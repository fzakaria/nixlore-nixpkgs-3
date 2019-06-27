From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxptp: init at 2.0
Date: Thu, 27 Jun 2019 03:05:14 +0000
Message-ID: <63803.rc297959662@nixpkgs.nixlore.dev>
In-Reply-To: <63803.rc297619390@nixpkgs.nixlore.dev>
References: <63803@nixpkgs.nixlore.dev> <63803.rc297619390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63803#discussion_r297959662
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/linuxptp/makefile-no-prefix.patch b/pkgs/os-specific/linux/linuxptp/makefile-no-prefix.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/makefile
> ++++ b/makefile
> +@@ -38,7 +38,7 @@ incdefs := $(shell $(srcdir)/incdefs.sh)
> + version := $(shell $(srcdir)/version.sh $(srcdir))
> + VPATH	= $(srcdir)
> + 
> +-prefix	= /usr/local
> ++prefix	=

it would be even better if you didn't have to specify it, as pkgs/stdenv/generic/setup.sh already provides a value for it.
