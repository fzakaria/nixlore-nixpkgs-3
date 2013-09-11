From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Wed, 11 Sep 2013 06:47:11 +0000
Message-ID: <909.c24216510@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-24216510
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting makes sense; if there was a good reason to update binutils, I guess we'll find out :-)

Here's the difference in the binutils ChangeLog between vesrions 2.23.1 and 2.23.2, if anyone finds it useful.
```
diff -r binutils_2.23.1/ChangeLog binutils_2.23.2/ChangeLog
0a1,21
> 2013-01-22  Alan Modra  <amodra@gmail.com>
> 
>       Apply mainline patches
>       2012-09-04  H.J. Lu  <hongjiu.lu@intel.com>
>       PR binutils/14493
>       * readelf.c (get_symbol_index_type): Check bad section index.
> 
> 2013-01-07  Roland McGrath  <mcgrathr@google.com>
> 
>       * objcopy.c (deterministic): Make int rather than bfd_boolean,
>       initialize to -1.
>       (strip_options, copy_options): Add -U/--disable-deterministic-archives.
>       (default_deterministic): New function.
>       (strip_main, copy_main): Handle -U.  Call default_deterministic.
>       (copy_usage, strip_usage): Describe -U.  Cite whether -D or -U is
>       the default based on DEFAULT_AR_DETERMINISTIC.
>       * doc/binutils.texi (objcopy, strip): Describe -U and effect of
>       configure options on -D.
> 
>       * ar.c (default_deterministic): Comment fix.
```
