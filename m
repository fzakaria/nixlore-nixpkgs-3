From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Mon, 16 Oct 2017 18:20:32 +0000
Message-ID: <30419.rc144927184@nixpkgs.nixlore.dev>
In-Reply-To: <30419.rc144703648@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.rc144703648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r144927184
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig
> +{ stdenv, lib, cctools, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig

so after you've mentioned it I've tried again with GNU libtool, this is how the build fails then:

```
[27/1119] LIBTOOL-STATIC obj/build/config/sanitizers/liboptions_sources.a
FAILED: obj/build/config/sanitizers/liboptions_sources.a 
rm -f obj/build/config/sanitizers/liboptions_sources.a && TOOL_VERSION=1508177652 python ../../build/toolchain/mac/filter_libtool.py libtool -static  -o obj/build/config/sanitizers/liboptions_sources.a obj/build/config/sanitizers/options_sources/sanitizer_options.o
Usage: /nix/store/y9f4wn79hrhdly3yb5766byrd7h398yy-libtool-2.4.6/bin/libtool [OPTION]... [MODE-ARG]...
Try 'libtool --help' for more information.
libtool:   error: unrecognised option: '-static'
```

IMHO this is because V8's build system assumes it's using darwin's libtool which behaves differently. As it probably doesn't make sense to patch V8's build system to use GNU's libtool (actually I don't now if that's feasible at all) I'd vote to just stick with darwin's version!?
