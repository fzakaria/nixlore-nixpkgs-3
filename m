From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: set correct -DCLANG_RESOURCE_DIR
Date: Wed, 14 Aug 2019 14:35:28 +0000
Message-ID: <66488.rc313909392@nixpkgs.nixlore.dev>
In-Reply-To: <66488.rc313881758@nixpkgs.nixlore.dev>
References: <66488@nixpkgs.nixlore.dev> <66488.rc313881758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66488#discussion_r313909392
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
> @@ -19,8 +19,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ] ++ stdenv.lib.optionals withMan [ pythonPackages.sphinx ];
>  
> +  clangVersion = lib.strings.removePrefix "clang-" llvmPackages.clang-unwrapped.name;

Thanks
