From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: 11.3 -> 12.0
Date: Wed, 26 Jun 2019 14:44:31 +0000
Message-ID: <63620.rc297706705@nixpkgs.nixlore.dev>
In-Reply-To: <63620.rc296754397@nixpkgs.nixlore.dev>
References: <63620@nixpkgs.nixlore.dev> <63620.rc296754397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63620#discussion_r297706705
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -99,8 +99,9 @@ stdenv.mkDerivation rec {
>  
>      # Fix xkeyboard config path for Qt
>      for path in mathematica Mathematica; do
> -      line=$(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//')
> -      sed -i -e "$line iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"" $path
> +      for line in $(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//'); do

@herberteuler Could you provide a PR for that? I guess, we might as well insert this export on the line 2 instead of matching by the regex.

I don't mind keeping 11.3 if someone wants to use it and willing to maintain.
