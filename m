From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratox: 0.2.1 -> 0.4
Date: Fri, 08 Dec 2017 03:14:29 +0000
Message-ID: <32417.rc155696518@nixpkgs.nixlore.dev>
In-Reply-To: <32417@nixpkgs.nixlore.dev>
References: <32417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32417#discussion_r155696518
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtoxcore/default.nix b/pkgs/development/libraries/libtoxcore/default.nix
> @@ -18,8 +18,10 @@ stdenv.mkDerivation rec {
>      "-DBOOTSTRAP_DAEMON=ON"
>    ];
>  
> -  buildInputs = [
> -    libsodium libmsgpack ncurses
> +  buildInputs = [ ncurses ];
> +
> +  propagatedBuildInputs = [

I believe propagatedBuildInputs only apply to python packages.
