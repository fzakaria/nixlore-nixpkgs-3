From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: 11.3 -> 12.0
Date: Wed, 26 Jun 2019 01:56:05 +0000
Message-ID: <63620.rc297457674@nixpkgs.nixlore.dev>
In-Reply-To: <63620.rc296754397@nixpkgs.nixlore.dev>
References: <63620@nixpkgs.nixlore.dev> <63620.rc296754397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63620#discussion_r297457674
X-GitHub-Login: herberteuler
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

IIRC the purpose of this change is to setup QT properly to use Mathematica in KDE. It exports `QT_XKB_CONFIG_ROOT`, such as in the following case (from `$out/libexec/Mathematica/Executables/mathematica`):

```
export QT_XKB_CONFIG_ROOT="/nix/store/17588p39scnw7y71y7f2wvhm5mpa63wi-xkeyboard-config-2.24/share/X11/xkb"
export QT_PLUGIN_PATH=${M_LIBRARY_PATH}/Qt-Plugins
```

The first line is added by this change.
