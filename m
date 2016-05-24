From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Tue, 24 May 2016 15:49:44 +0000
Message-ID: <15596.c221315585@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-221315585
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done some work in parallel, so here are the bits that you could use.
Pcre2 is now updated to work with fish. You can use it as soon as #15672 lands.

``` diff
 { stdenv, fetchurl, ncurses, nettools, python, which, groff, gettext, man-db,
-  bc, libiconv, coreutils, gnused, kbd, utillinux, glibc }:
+  bc, libiconv, coreutils, gnused, kbd, utillinux, glibc, pcre2 }:

# ...

-  buildInputs = [ ncurses libiconv ];
+  configureFlags = [ "--without-included-pcre2" ];
+
+  buildInputs = [ ncurses libiconv pcre2 ];
```

We have also hit an issue with TERM{,INFO{,_DIRS}} variables, as fish cannot (and does not want to) update itself once it has started its interactive mode. We therefore need to export these vars soon enough for fish to catch them, or wait for some fix upstream. See #15384 and https://github.com/fish-shell/fish-shell/issues/3060
