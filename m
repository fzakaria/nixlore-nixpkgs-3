From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exult: 1.4.9rc1 -> 1.5.0git
Date: Wed, 04 Mar 2020 08:07:38 +0000
Message-ID: <74962.rc387502679@nixpkgs.nixlore.dev>
In-Reply-To: <74962.patch.e3d7877cec4b@nixpkgs.nixlore.dev>
References: <74962@nixpkgs.nixlore.dev> <74962.patch.e3d7877cec4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74962#discussion_r387502679
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/exult/default.nix b/pkgs/games/exult/default.nix
> @@ -12,35 +12,30 @@ let
> [...]
> +    owner = "exult";
> +    repo = "exult";
> +    rev = "b727abfffc08a54e528bc1194d0de8562d18d74e";
> +    sha256 = "1nvxpsycn7r2yiqlyjq8rx9wy2ywc8lnqivh6jzdh9rxryq05j94";
>    };
>  
> -  configureFlags = [ "--disable-tools" ];
> +  preConfigure = "./autogen.sh";

Add `autoreconfHook` (instead of `automake` and `autoconf` and `libtool`) to `nativeBuildInputs`.
