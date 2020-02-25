From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 21:53:32 +0000
Message-ID: <80224.rc384149124@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc383937564@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc383937564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384149124
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/bootstrap.nix b/pkgs/development/compilers/gambit/bootstrap.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation {
>    buildInputs = [ autoconf ];
>  
>    configurePhase = ''
> +    export CC=${gcc}/bin/gcc CXX=${gcc}/bin/g++ \
> +           CPP=${gcc}/bin/cpp CXXCPP=${gcc}/bin/cpp LD=${gcc}/bin/ld \
> +           XMKMF=${coreutils}/bin/false
> +    unset CFLAGS LDFLAGS LIBS CPPFLAGS CXXFLAGS

Since we're using GCC anyway, we might take advantage of it to bootstrap 10x faster (as per the 2 year old benchmark I posted).
