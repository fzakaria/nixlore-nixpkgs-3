From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: 4.3.1 -> 4.5.0
Date: Thu, 16 Mar 2017 17:49:41 +0000
Message-ID: <23943.rc106486749@nixpkgs.nixlore.dev>
In-Reply-To: <23943.rc106347848@nixpkgs.nixlore.dev>
References: <23943@nixpkgs.nixlore.dev> <23943.rc106347848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23943#discussion_r106486749
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -2,18 +2,25 @@
> [...]
>  
>    # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
>    # then stops downstream builds (mariadb in particular) from detecting it. This
>    # option should remove the prefix and give us a working jemalloc.
>    configureFlags = stdenv.lib.optional stdenv.isDarwin "--with-jemalloc-prefix=";
>  
> +  preInstall = ''
> +    substituteInPlace bin/jeprof --replace '#! /usr/bin/env perl' '#!/run/current-system/sw/bin/perl'

Indeed this should point to Perl in the store and not to the symlink in `current-system`.
But do we want jemalloc to depend on Perl ?  :/
