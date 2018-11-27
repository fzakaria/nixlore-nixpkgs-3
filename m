From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: fix cross compilation
Date: Tue, 27 Nov 2018 22:30:32 +0000
Message-ID: <51145.rc236873342@nixpkgs.nixlore.dev>
In-Reply-To: <51145.rc236850748@nixpkgs.nixlore.dev>
References: <51145@nixpkgs.nixlore.dev> <51145.rc236850748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51145#discussion_r236873342
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/jfsutils/ar-fix.patch b/pkgs/tools/filesystems/jfsutils/ar-fix.patch
> @@ -0,0 +1,10 @@
> +--- jfsutils-1.1.15/configure.in.orig	2018-11-27 20:46:55.830242385 +0300
> ++++ jfsutils-1.1.15/configure.in	2018-11-27 20:47:00.596307630 +0300
> +@@ -15,6 +15,7 @@
> + AC_PATH_PROG(LN, ln, ln)
> + AC_PROG_LN_S
> + AC_PROG_RANLIB
> ++AM_PROG_AR

I still don't get when patch is applied w/ -p0 or -p1. This one required -p1, the reiserfsprogs required a patch to be applied w/ -p0. 

It would be nice if somebody explains it.
