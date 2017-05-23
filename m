From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_34.llvm: fix output of llvm-config
Date: Tue, 23 May 2017 17:41:55 +0000
Message-ID: <26024.rc118058155@nixpkgs.nixlore.dev>
In-Reply-To: <26024.patch.4c4f50ce76ae@nixpkgs.nixlore.dev>
References: <26024@nixpkgs.nixlore.dev> <26024.patch.4c4f50ce76ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26024#discussion_r118058155
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.4/llvm.nix b/pkgs/development/compilers/llvm/3.4/llvm.nix
> @@ -29,12 +29,16 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs =
> -    [ perl groff cmake libxml2 libffi ]
> -    ++ stdenv.lib.optional (!stdenv.isDarwin) python2 /*
> +    [ perl groff cmake libxml2 libffi python2 ] /*

this will hopefully also fix darwin.
