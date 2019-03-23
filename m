From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Sat, 23 Mar 2019 01:03:26 +0000
Message-ID: <57591.rc268374967@nixpkgs.nixlore.dev>
In-Reply-To: <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268374967
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -90,6 +94,16 @@ in stdenv.mkDerivation rec {
>      "-DBUILD_TESTING=${if doCheck then "ON" else "OFF"}"
>    ];
>  
> +  postInstall = ''
> +    cp "${stdenv.lib.makeBinPath [ squashfsTools ]}/mksquashfs" "$out/lib/appimagekit/"

`${squashfsTools}/bin/mksquashfs` would suffice
