From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: fix cross compilation
Date: Wed, 28 Nov 2018 01:07:52 +0000
Message-ID: <51145.rc236908045@nixpkgs.nixlore.dev>
In-Reply-To: <51145.rc236850748@nixpkgs.nixlore.dev>
References: <51145@nixpkgs.nixlore.dev> <51145.rc236850748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51145#discussion_r236908045
X-GitHub-Login: dtzWill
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

The `-p` flag (`-p0`, `-p1`, ...) controls how many "levels" are removed from the filenames mentioned in the patch text.

I like the explanation given in BSD's patch: https://www.freebsd.org/cgi/man.cgi?patch(1) 

`-p1` is our default since many patches describe differences in files named `a/foo/bar` vs `b/foo/bar`; with `-p1` we're saying "drop the `a/` and `b/` parts of the filenames used".  `-p0` says don't strip, `-p2` says strip two levels, and so on.
FWIW our `fetchpatch` (built on patchutils) has arguments to adjust patch levels, something I learned much later than I learned about setting `patchFlags` :).  Anyway, hope that helps!
