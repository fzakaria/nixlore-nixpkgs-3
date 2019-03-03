From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Sun, 03 Mar 2019 01:21:19 +0000
Message-ID: <56740.rc261848056@nixpkgs.nixlore.dev>
In-Reply-To: <56740.patch.d2688a4f9ced@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev> <56740.patch.d2688a4f9ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#discussion_r261848056
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -54,8 +100,13 @@ buildPythonApplication rec {
> [...]
> +    terminfo_src=${if stdenv.isDarwin then
> +      ''"$out/Applications/kitty.app/Contents/Resources/terminfo"''
> +      else
> +      "$out/share/terminfo"}
> +
>      mkdir -p $terminfo/share
> -    mv $out/share/terminfo $terminfo/share/terminfo
> +    mv "$terminfo_src" $terminfo/share/terminfo

Does the app pick up the terminfo dirs?
