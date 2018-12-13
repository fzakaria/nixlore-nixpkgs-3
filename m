From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: Fix pkgsStatic build
Date: Thu, 13 Dec 2018 21:11:18 +0000
Message-ID: <51965.rc241562541@nixpkgs.nixlore.dev>
In-Reply-To: <51965.patch.cb5a7bdc3a48@nixpkgs.nixlore.dev>
References: <51965@nixpkgs.nixlore.dev> <51965.patch.cb5a7bdc3a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51965#discussion_r241562541
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -17,12 +19,17 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  makeFlags = [ "PREFIX=$(out)" "INCLUDEDIR=$(dev)/include" ];
> +  makeFlags = [ "PREFIX=$(out)" "INCLUDEDIR=$(dev)/include" ]
> +    # TODO always define both
> +    ++ stdenv.lib.optional (!enableStatic) "BUILD_STATIC=no"
> +    ++ stdenv.lib.optional (!enableShared) "BUILD_SHARED=no"

```
makeFlags = [ 
  "PREFIX=$(out)" 
  "INCLUDEDIR=$(dev)/include"
  "BUILD_STATIC=${if enableStatic then "yes" else "now"}"
  "BUILD_SHARED=${if enableShared then "yes" else "now"}"
]
```
