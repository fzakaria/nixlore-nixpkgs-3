From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwimap pollution of `include/`
Date: Sun, 10 Dec 2017 08:09:42 +0000
Message-ID: <32302.rc155940847@nixpkgs.nixlore.dev>
In-Reply-To: <32302.patch.939e71fa40ba@nixpkgs.nixlore.dev>
References: <32302@nixpkgs.nixlore.dev> <32302.patch.939e71fa40ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32302#discussion_r155940847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/uwimap/default.nix b/pkgs/tools/networking/uwimap/default.nix
> @@ -29,8 +29,8 @@ stdenv.mkDerivation {
>      "-I${openssl.dev}/include/openssl";
>  
>    installPhase = ''
> -    mkdir -p $out/bin $out/lib $out/include
> -    cp c-client/*.h c-client/linkage.c $out/include
> +    mkdir -p $out/bin $out/lib $out/include/c-client
> +    cp c-client/*.h c-client/linkage.c $out/include/c-client/

Is `linkage.c` really wanted in `$out/include`?
