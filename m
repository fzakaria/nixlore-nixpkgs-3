From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libindicator: Fix indicator path
Date: Mon, 18 Jan 2021 12:07:55 +0000
Message-ID: <79832.rc559521426@nixpkgs.nixlore.dev>
In-Reply-To: <79832.patch.c0ef8f6890f6@nixpkgs.nixlore.dev>
References: <79832@nixpkgs.nixlore.dev> <79832.patch.c0ef8f6890f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79832#discussion_r559521426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libindicator/default.nix b/pkgs/development/libraries/libindicator/default.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace configure \
>        --replace 'LIBINDICATOR_LIBS+="$LIBM"' 'LIBINDICATOR_LIBS+=" $LIBM"'
> +    substituteInPlace libindicator/indicator3-0.4.pc.in.in \
> +      --replace 'indicatordir=''${libdir}' 'indicatordir=/run/current-system/sw/lib'

```suggestion
      --replace 'indicatordir=''${libdir}' 'indicatordir=/run/current-system/sw/lib'
```
