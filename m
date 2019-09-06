From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 3.0.0-delta -> 4.0.3 (fixes broken package)
Date: Fri, 06 Sep 2019 11:56:05 +0000
Message-ID: <68158.rc321700248@nixpkgs.nixlore.dev>
In-Reply-To: <68158.rc321688962@nixpkgs.nixlore.dev>
References: <68158@nixpkgs.nixlore.dev> <68158.rc321688962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68158#discussion_r321700248
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -1,46 +1,68 @@
> [...]
>    buildInputs = [
> -    unzip qtbase lua5_1 hunspell libzip yajl boost
> -    luafilesystem luazip lrexlib-pcre luasql-sqlite3
> +    pcre pugixml qtbase qtmultimedia luaEnv libzip libGLU yajl boost hunspell
>    ];
>  
> -  preConfigure = "cd src";
> +  WITH_FONTS = false;

Done.
