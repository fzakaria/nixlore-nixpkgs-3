From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.0.a51 -> 2.1.0
Date: Fri, 16 Jun 2017 13:41:32 +0000
Message-ID: <26633.rc122443675@nixpkgs.nixlore.dev>
In-Reply-To: <26633.rc122428424@nixpkgs.nixlore.dev>
References: <26633@nixpkgs.nixlore.dev> <26633.rc122428424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26633#discussion_r122443675
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -194,8 +196,8 @@ let
>          # export parts of the build environment
>          for script in "$out"/bin/*; do
>            wrapProgram "$script" \
> -            --set FAUSTLIB "${faust}/lib/faust" \
> -            --set FAUST_LIB_PATH "${faust}/lib/faust" \
> +            --set FAUSTLIB "${faust}/share/faust" \

I just built your PR ( you need `stdenv.lib.getVersion`) and saw it still keeps the shared libraries in `lib` so that is fine. I suppose `FAUSTLIB` affects the `.lib` files.
