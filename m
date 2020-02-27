From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Thu, 27 Feb 2020 01:44:35 +0000
Message-ID: <80224.rc384869958@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc384786709@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc384786709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384869958
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -7,38 +19,48 @@ stdenv.mkDerivation rec {
> [...]
> -      #--enable-inline-jumps
> -      #--enable-char-size=1" ; default is 4
> -    )
> -    ./configure ''${options[@]}
> +    # OS-specific paths are hardcoded in ./configure
> +    substituteInPlace config.status \
> +      --replace /usr/local/opt/openssl/lib "${openssl}/lib" \
> +      --replace /usr/local/opt/openssl@1.1/lib "${openssl}/lib"

Yup. I saw that and I fixed it. The naming of package outputs can be confusing.
