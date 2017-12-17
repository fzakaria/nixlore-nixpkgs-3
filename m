From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratox: 0.2.1 -> 0.4
Date: Sun, 17 Dec 2017 14:36:58 +0000
Message-ID: <32417.rc157369851@nixpkgs.nixlore.dev>
In-Reply-To: <32417.rc155696518@nixpkgs.nixlore.dev>
References: <32417@nixpkgs.nixlore.dev> <32417.rc155696518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32417#discussion_r157369851
X-GitHub-Login: orivej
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

`ratox` should not explicitly link with `libsodium` and `libmsgpack` because it does not include their headers and is not linked with them statically. I have removed the change to `libtoxcore`.
