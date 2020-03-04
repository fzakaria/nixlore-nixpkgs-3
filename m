From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage: refactoring extractType2 to avoid use of appimage packer
Date: Wed, 04 Mar 2020 13:46:40 +0000
Message-ID: <81572.rc387675232@nixpkgs.nixlore.dev>
In-Reply-To: <81572.patch.3443b693cc10@nixpkgs.nixlore.dev>
References: <81572@nixpkgs.nixlore.dev> <81572.patch.3443b693cc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81572#discussion_r387675232
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -1,37 +1,48 @@
> [...]
> -      bsdtar -x -C $out -f $src
> +      # https://github.com/AppImage/libappimage/blob/ca8d4b53bed5cbc0f3d0398e30806e0d3adeaaab/src/libappimage/utils/MagicBytesChecker.cpp#L45-L63
> +      eval $(r2 $src -nn -Nqc "p8j 3 @ 8" |
> +        jq -r '{appimageSignature: (.[:-1]|implode), appimageType: .[-1]}|
> +          @sh "appimageSignature=\(.appimageSignature) appimageType=\(.appimageType)"')
> +
> +      # check AppImage signature
> +      if [[ $appimageSignature != "AI" ]]; then

```suggestion
      if [[ "$appimageSignature" != "AI" ]]; then
```
