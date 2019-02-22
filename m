From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Fri, 22 Feb 2019 17:15:35 +0000
Message-ID: <56199.rc259433870@nixpkgs.nixlore.dev>
In-Reply-To: <56199.rc259426031@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.rc259426031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259433870
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -90,124 +89,126 @@ let self = stdenv.mkDerivation {
> [...]
> +      "-Dgallium-omx=bellagio"
> +      # (enableFeature stdenv.isLinux "omx-bellagio")
> +      "-Dgallium-va=true"
> +      # (enableFeature stdenv.isLinux "va")
> +    ];
>  
>    buildInputs = with xorg; [
> +    flex bison

Like https://gitlab.freedesktop.org/mesa/mesa/blob/master/src/mesa/program/meson.build#L32?
