From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 20:07:16 +0000
Message-ID: <80224.rc384097774@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc383620947@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc383620947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384097774
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>        #--enable-inline-jumps
>        #--enable-char-size=1" ; default is 4
>      )
> +    export CC=${gcc}/bin/gcc CXX=${gcc}/bin/g++ \

I think I have seen comparisons of latest-at-the-time releases where Clang was generating noticeably faster code. For some input code bases and target CPUs… I think these comparisons coexisted with the opposite comparisons for the same compiler versions.

I would not be surprised if Clang is 10% faster (for the current versions in Nixpkgs). Or 10% slower.
