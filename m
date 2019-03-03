From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Sun, 03 Mar 2019 02:32:18 +0000
Message-ID: <56740.rc261849352@nixpkgs.nixlore.dev>
In-Reply-To: <56740.rc261848089@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev> <56740.rc261848089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#discussion_r261849352
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -19,12 +32,32 @@ buildPythonApplication rec {
> [...]
>    ];
>  
> -  nativeBuildInputs = [ pkgconfig which sphinx ncurses ];
> +  nativeBuildInputs = [
> +    pkgconfig which sphinx ncurses
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    imagemagick
> +    libicns

libicns is used only for the png2icns program. png2icns is only used by kitty during compilation. kitty does not use the libicns library (at compile time or at run time).
