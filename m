From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Wed, 28 Jun 2017 21:59:16 +0000
Message-ID: <26897.rc124667693@nixpkgs.nixlore.dev>
In-Reply-To: <26897.rc124564805@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev> <26897.rc124564805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#discussion_r124667693
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -46,6 +46,9 @@ stdenv.mkDerivation rec {
>    buildInputs = lib.optional (mouseSupport && stdenv.isLinux) gpm;
>  
>    preConfigure = ''
> +    # These paths end up in the default lookup chain.
> +    export TERMINFO_DIRS=/etc/terminfo
> +
>      export PKG_CONFIG_LIBDIR="$dev/lib/pkgconfig"

Yeah, that seems to be a recurring thing. I would like people to fix things when they are glaring in my face, and preferably also before they do a pull request for new features. I.e., to go over whatever wrong things the person before you has done and to fix it.

I.e., instead of arguing over it, wouldn't it be faster to just fix it and amend a commit? The alternative would be for me to create a PR specifically to fix whatever stupid quoting people do.
