From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: adding application launchers
Date: Sun, 02 Dec 2018 05:40:51 +0000
Message-ID: <51363.rc238085671@nixpkgs.nixlore.dev>
In-Reply-To: <51363.rc238085649@nixpkgs.nixlore.dev>
References: <51363@nixpkgs.nixlore.dev> <51363.rc238085649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51363#discussion_r238085671
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -65,6 +65,31 @@ stdenv.mkDerivation rec {
>      ln -s "$out/opt/scilab-${ver}/bin/scilab" "$out/bin/scilab-${ver}"
>      ln -s "$out/opt/scilab-${ver}/bin/scilab" "$out/bin/scilab"
>      ln -s "scilab-${ver}" "$out/bin/scilab-${majorVer}"
> +
> +    mkdir -p "$out/share/applications"
> +    mv "$out/opt/scilab-${ver}/share/applications/scilab-adv-cli.desktop" "$out/share/applications"

Not a bad idea, that's exactly what I started out with, but it (the error from mv) said no file was found.
