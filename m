From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Thu, 29 Jun 2017 07:23:51 +0000
Message-ID: <26897.rc124728282@nixpkgs.nixlore.dev>
In-Reply-To: <26897.rc124564805@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev> <26897.rc124564805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#discussion_r124728282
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

@Ralith If you would be so kind to tell me how I can tell you in the kindest possible way that your assumptions are wrong, then I can tell you that.
