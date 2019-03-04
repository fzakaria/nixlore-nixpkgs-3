From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Darwin support for ccls
Date: Mon, 04 Mar 2019 19:56:51 +0000
Message-ID: <56673.rc262218905@nixpkgs.nixlore.dev>
In-Reply-To: <56673.patch.41a675258f35@nixpkgs.nixlore.dev>
References: <56673@nixpkgs.nixlore.dev> <56673.patch.41a675258f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56673#discussion_r262218905
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccls/default.nix b/pkgs/development/tools/misc/ccls/default.nix
> @@ -13,9 +13,13 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake makeWrapper ];
> -  buildInputs = with llvmPackages; [ clang-unwrapped llvm rapidjson ];
> +  buildInputs = with llvmPackages; [ clang clang-unwrapped llvm rapidjson ];

`clang` shouldn't be needed if it's already a clang based stdenv.
