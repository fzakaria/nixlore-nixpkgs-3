From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `optipng`: Segmentation Fault in master
Date: Mon, 14 Aug 2017 20:22:09 +0000
Message-ID: <28106.c322298711@nixpkgs.nixlore.dev>
In-Reply-To: <28106@nixpkgs.nixlore.dev>
References: <28106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28106#issuecomment-322298711
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a blurb from optipng's `configure` script:

```bash
sed_config="
    s|@prefix@|$prefix|g
    s|@exec_prefix@|$exec_prefix|g
    s|@bindir@|$bindir|g
    s|@mandir@|$mandir|g
    s|@man1dir@|$man1dir|g
    s|@USE_SYSTEM_LIBPNG_TRUE@|$USE_SYSTEM_LIBPNG_TRUE|g
    s|@USE_SYSTEM_LIBPNG_FALSE@|$USE_SYSTEM_LIBPNG_FALSE|g
    s|@USE_SYSTEM_ZLIB_TRUE@|$USE_SYSTEM_ZLIB_TRUE|g
    s|@USE_SYSTEM_ZLIB_FALSE@|$USE_SYSTEM_ZLIB_FALSE|g
    s|@CC@|${CC-cc}|g
    s|@CFLAGS@|${CFLAGS--O}|g
    s|@CPP@|${CPP-\$(CC) -E}|g
    s|@CPPFLAGS@|${CPPFLAGS-}|g
    s|@LD@|${LD-\$(CC)}|g
    s|@LDFLAGS@|${LDFLAGS--s}|g
    s|@AR@|${AR-ar}|g
    s|@ARFLAGS@|${ARFLAGS-cru}|g
    s|@RANLIB@|${RANLIB-ranlib}|g
    s|@LIBS@|${LIBS-}|g
    s|@LIBM@|${LIBM--lm}|g
    s|@LIBZ@|${LIBZ--lz}|g
    s|@LIBPNG@|${LIBPNG--lpng}|g
    s|@DIFF@|${DIFF-diff -b -u}|g
    s|@RM_F@|${RM_F-rm -f}|g
    s|@LIBPNG_MK@|${LIBPNG_MK-Makefile}|g
    s|@LIBPNG_MK_DEF@|${LIBPNG_MK_DEF-PNGLIBCONF_H_PREBUILT=pnglibconf.h.optipng}|g
    s|@LIBPNG_DISTCLEAN@|${LIBPNG_DISTCLEAN-distclean}|g
    s|@LIBPNG_DISTCLEAN_XCMD@|${LIBPNG_DISTCLEAN_XCMD-true}|g
    s|@ZLIB_MK@|${ZLIB_MK-Makefile}|g
    s|@ZLIB_DISTCLEAN@|${ZLIB_DISTCLEAN-distclean}|g
    s|@[A-Z]*_MK@|Makefile|g
    s| *\$||
"
```

If I understand your comment, @Ericson2314's, it looks like optipng's build system is doing precisely what you describe: `    s|@LD@|${LD-\$(CC)}|g`

So when `$LD` isn't set, it defaults to configuring the `Makefile` such that it uses `$CC` as the linker, and I suppose the theory is that they depend on behavior available when invoking `ld` through e.g. `gcc` (though I don't know precisely what that may be).

It would seem reasonable take the `export LD=$CC` (on a per package basis) approach as a solution. I think this can safely be considered a bug in the upstream packages' build systems.
