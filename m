From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icon-lang: fix build
Date: Sat, 22 Feb 2020 23:05:05 +0000
Message-ID: <80714.rc382948418@nixpkgs.nixlore.dev>
In-Reply-To: <80714.patch.0302cbf42bde@nixpkgs.nixlore.dev>
References: <80714@nixpkgs.nixlore.dev> <80714.patch.0302cbf42bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80714#discussion_r382948418
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/icon-lang/default.nix b/pkgs/development/interpreters/icon-lang/default.nix
> @@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = stdenv.lib.optionals withGraphics [ libX11 libXt ];
>  
> +  patches = [
> +    # Adapted from https://github.com/gtownsend/icon/commit/bfc4a6004d0d3984c8066289b8d8e563640c4ddd

Did you try this?
```
patches = [
  (fetchpatch {
    url = "https://github.com/gtownsend/icon/commit/bfc4a6004d0d3984c8066289b8d8e563640c4ddd.patch";
    sha256 = ...
    excludes = [
      "doc/relnotes.htm"
      "src/h/version.h"
    ];
  })
];
```

Hopefully the `#  Contributor:  Cheyenne Wills` isn't going to be an issue :crossed_fingers:
