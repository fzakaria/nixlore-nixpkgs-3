From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 4.3.2 -> 5.0.1
Date: Fri, 03 May 2019 22:51:17 +0000
Message-ID: <60744.rc280950507@nixpkgs.nixlore.dev>
In-Reply-To: <60744.patch.8cba1c77278b@nixpkgs.nixlore.dev>
References: <60744@nixpkgs.nixlore.dev> <60744.patch.8cba1c77278b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60744#discussion_r280950507
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -120,6 +120,9 @@ let
>    builder = ''
>      # gcc-6.4.0/include/c++/6.4.0/cstdlib:75:15: fatal error: 'stdlib.h' file not found
>      NIX_CFLAGS_COMPILE="$( echo ${clang.default_cxx_stdlib_compile} ) $NIX_CFLAGS_COMPILE"

Whhhyyyyyyy

1) Do we really not build with clang? :cry:
2) WTF putting CXXFLAGS in CFLAGS, yikes
3) WTF the mix of headers, compilers, runtime libraries-- do we even know what combination is used? Is it consistent throughout the various builds?!

..... And this isn't even something you're adding, so don't worry about it.  But... :(. D'oh.
