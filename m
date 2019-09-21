From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 03:37:14 +0000
Message-ID: <69182.rc326845466@nixpkgs.nixlore.dev>
In-Reply-To: <69182.patch.8c8f083e66c2@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev> <69182.patch.8c8f083e66c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#discussion_r326845466
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
> @@ -1,17 +1,20 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, glib, pkgconfig, udev, libgudev }:
> +{ stdenv, fetchFromGitHub, meson, ninja, glib, pkgconfig, udev, libgudev }:
>  
>  stdenv.mkDerivation rec {
>    pname = "libwacom";
> -  version = "0.33";
> +  version = "1.1";

```suggestion
  version = "1.1";
  
  outputs = [ "out" "dev" ];
```

makes it a split package.
