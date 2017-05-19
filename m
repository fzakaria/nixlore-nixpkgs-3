From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Fri, 19 May 2017 17:12:09 +0000
Message-ID: <25921.rc117529565@nixpkgs.nixlore.dev>
In-Reply-To: <25921.patch.3d1c1c5af3e1@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev> <25921.patch.3d1c1c5af3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#discussion_r117529565
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/clang/default.nix b/pkgs/development/compilers/llvm/4/clang/default.nix
> @@ -13,20 +13,32 @@ let
>        mv clang-tools-extra-* $sourceRoot/tools/extra
>      '';
>  
> -    buildInputs = [ cmake libedit libxml2 llvm python ];
> +    buildInputs = [ cmake libedit libxml2 llvm python python.pkgs.sphinx ];

since this is a rebuild for darwin anyway, can you move cmake, ... to `nativeBuildInputs`
