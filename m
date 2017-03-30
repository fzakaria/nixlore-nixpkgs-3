From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gpgme: 1.8.0 -> 1.9.0
Date: Thu, 30 Mar 2017 23:22:09 +0000
Message-ID: <24491.rc109060478@nixpkgs.nixlore.dev>
In-Reply-To: <24491@nixpkgs.nixlore.dev>
References: <24491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24491#discussion_r109060478
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -24,20 +16,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    NIX_CFLAGS_COMPILE =
>      with stdenv; lib.optional (system == "i686-linux") "-D_FILE_OFFSET_BITS=64";
>  
> -  AM_CXXFLAGS =
> -    with stdenv; lib.optional (isDarwin) "-D_POSIX_C_SOURCE=200809L";
> -

That should be fixed in 1.9.0: https://bugs.gnupg.org/gnupg/issue2910

Thanks @orivej for noticing this.
