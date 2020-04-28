From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.5.60 -> 1.5.86
Date: Tue, 28 Apr 2020 23:44:42 +0000
Message-ID: <86228.rc416989765@nixpkgs.nixlore.dev>
In-Reply-To: <86228.patch.897a1e639380@nixpkgs.nixlore.dev>
References: <86228@nixpkgs.nixlore.dev> <86228.patch.897a1e639380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86228#discussion_r416989765
X-GitHub-Login: Shou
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

Isn't an absolute path, i.e. `$out/bin/etcher` safer here?
