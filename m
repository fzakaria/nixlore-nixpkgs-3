From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goxel: re-enable aarch64
Date: Fri, 19 Apr 2019 14:56:20 +0000
Message-ID: <59882.rc277007446@nixpkgs.nixlore.dev>
In-Reply-To: <59882.patch.a1a83d3dc595@nixpkgs.nixlore.dev>
References: <59882@nixpkgs.nixlore.dev> <59882.patch.a1a83d3dc595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59882#discussion_r277007446
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/goxel/default.nix b/pkgs/applications/graphics/goxel/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      description = "Open Source 3D voxel editor";
>      homepage = https://guillaumechereau.github.io/goxel/;
>      license = licenses.gpl3;
> -    platforms = [ "x86_64-linux" ]; # see https://github.com/guillaumechereau/goxel/issues/125
> +    platforms = [ platforms.linux ];

It's not working because `stdenv.lib.platforms.linux` is a list.

```suggestion
    platforms = platforms.linux;
```
