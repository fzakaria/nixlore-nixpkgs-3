From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imwheel: init at 1.0.0pre12
Date: Fri, 23 Nov 2018 22:37:52 +0000
Message-ID: <50868.rc236024065@nixpkgs.nixlore.dev>
In-Reply-To: <50868.patch.c5933f4bf2fb@nixpkgs.nixlore.dev>
References: <50868@nixpkgs.nixlore.dev> <50868.patch.c5933f4bf2fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50868#discussion_r236024065
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/imwheel/default.nix b/pkgs/tools/X11/imwheel/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, libX11, libXext, libXi, libXmu, libXt, libXtst }:
> +
> +stdenv.mkDerivation rec {
> +  name = "imwheel-1.0.0pre12";
> +
> +  src = fetchurl {
> +    url = "http://downloads.sourceforge.net/imwheel/${name}.tar.gz";

```suggestion
    url = "mirror://sourceforge/imwheel/${name}.tar.gz";
```

fetchurl has mirror urls. See https://github.com/NixOS/nixpkgs/blob/04719a005202a9b0a8e815c90f94a5e9a1fce05d/pkgs/build-support/fetchurl/mirrors.nix#L8
