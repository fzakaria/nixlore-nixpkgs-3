From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: use makeWrapper rather than wrapProgram
Date: Wed, 08 May 2019 20:48:32 +0000
Message-ID: <61060.rc282243452@nixpkgs.nixlore.dev>
In-Reply-To: <61060.rc281507421@nixpkgs.nixlore.dev>
References: <61060@nixpkgs.nixlore.dev> <61060.rc281507421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61060#discussion_r282243452
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
> @@ -48,7 +48,10 @@ with luaPackages; stdenv.mkDerivation rec {
>    LUA_PATH  = "${lgi}/share/lua/${lua.luaversion}/?.lua;;";
>  
>    postInstall = ''
> -    wrapProgram $out/bin/awesome \
> +    # Don't use wrapProgram or or the wrapper will duplicate the --search

Seen this too late, sorry. But I fixed it with the changes in https://github.com/NixOS/nixpkgs/pull/61161
