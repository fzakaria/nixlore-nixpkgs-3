From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub: 1.6.0 -> 1.7.1
Date: Sat, 27 Jan 2018 23:50:06 +0000
Message-ID: <34326.rc164284763@nixpkgs.nixlore.dev>
In-Reply-To: <34326.patch.b07f0f9eece7@nixpkgs.nixlore.dev>
References: <34326@nixpkgs.nixlore.dev> <34326.patch.b07f0f9eece7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34326#discussion_r164284763
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -4,18 +4,34 @@ let
> [...]
>        repo = "dub";
>        rev = "v${version}";
> -      sha256 = "1xjr5pp263lbcd4harxy1ybh7q0kzj9iyy63ji6pn66fizrgm7zk";
> +      sha256 = "09bcc9bq2z1rbm8sdip1l81y5p8q13r30k02lzifyasiplrnpvlv";
>      };
>  
>      postPatch = ''
> +      # TODO Remove with next release which contains https://github.com/dlang/dub/pull/1354

Why not just apply https://patch-diff.githubusercontent.com/raw/dlang/dub/pull/1354.patch in `patches`?
