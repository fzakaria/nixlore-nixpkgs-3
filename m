From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Sun, 03 Mar 2019 01:23:24 +0000
Message-ID: <56740.rc261848089@nixpkgs.nixlore.dev>
In-Reply-To: <56740.patch.d2688a4f9ced@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev> <56740.patch.d2688a4f9ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#discussion_r261848089
X-GitHub-Login: matthewbauer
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

Libraries should be in buildInputs.
