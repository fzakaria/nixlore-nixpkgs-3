From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 21:57:56 +0000
Message-ID: <58634.rc271066681@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686409@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r271066681
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix b/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix
> @@ -27,13 +28,36 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> +    searchHardCodedPaths
> +    patchShebangs .

Still seeing these references https://gist.github.com/worldofpeace/d11d8f134a4f95d2742ccabe496ddb14

Perhaps a script that finds executables in the `src` and checks if they exist in `out`
could be helpful to investigate quickly.
