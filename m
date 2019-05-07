From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: use makeWrapper rather than wrapProgram
Date: Tue, 07 May 2019 07:42:24 +0000
Message-ID: <61060.rc281507421@nixpkgs.nixlore.dev>
In-Reply-To: <61060.patch.88f84c08d7ad@nixpkgs.nixlore.dev>
References: <61060@nixpkgs.nixlore.dev> <61060.patch.88f84c08d7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61060#discussion_r281507421
X-GitHub-Login: rasendubi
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

nitpick: `or or` -> `or`
