From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Thu, 19 Sep 2019 17:51:15 +0000
Message-ID: <68952.rc326305110@nixpkgs.nixlore.dev>
In-Reply-To: <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev> <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#discussion_r326305110
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -54,6 +54,8 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>    ++ lib.optionals xmlSupport    [ pkgs.libxml2 pkgs.libxslt ]
>    ++ lib.optionals tlsSupport    [ pkgs.openssl pkgs.gnutls ]
>    ++ lib.optionals openglSupport [ pkgs.libGLU_combined pkgs.mesa.osmesa pkgs.libdrm ]
> +  ++ lib.optionals faudioSupport [ pkgs.faudio ]
> +  ++ lib.optional vkd3dSupport [ pkgs.vkd3d ]

```suggestion
  ++ lib.optionals vkd3dSupport [ pkgs.vkd3d ]
```

That fix compilation for me
