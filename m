From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.5.60 -> 1.5.86
Date: Wed, 29 Apr 2020 07:06:20 +0000
Message-ID: <86228.rc417107005@nixpkgs.nixlore.dev>
In-Reply-To: <86228.rc416989765@nixpkgs.nixlore.dev>
References: <86228@nixpkgs.nixlore.dev> <86228.rc416989765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86228#discussion_r417107005
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -55,33 +45,33 @@ in stdenv.mkDerivation rec {
> [...]
> +
> +    cp -a usr/share/* $out/share
> +    cp -a opt/balenaEtcher/{locales,resources} $out/share/${pname}
>  
> -    # We'll use our Nixpkgs electron_3 instead
> -    rm $out/opt/balenaEtcher/balena-etcher-electron
> +    substituteInPlace $out/share/applications/balena-etcher-electron.desktop \
> +      --replace 'Exec=/opt/balenaEtcher/balena-etcher-electron' 'Exec=${pname}'

Maybe, but the vast majority of desktop files on my system have only relative names in them:

`find -name "*.desktop" -type f -exec grep Exec {} \;`

Not sure what is the policy in nixpkgs.
