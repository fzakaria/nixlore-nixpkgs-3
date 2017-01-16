From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: 2.3 -> 2.8
Date: Mon, 16 Jan 2017 19:16:43 +0000
Message-ID: <21909.rc96290946@nixpkgs.nixlore.dev>
In-Reply-To: <21909.rc96148991@nixpkgs.nixlore.dev>
References: <21909@nixpkgs.nixlore.dev> <21909.rc96148991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21909#discussion_r96290946
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -2,10 +2,10 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "rtags-${version}";
> -  version = "2.3";
> +  version = "2.8";
>  
>    buildInputs = [ cmake llvmPackages.llvm openssl llvmPackages.clang emacs ]
> -    ++ lib.optional stdenv.isDarwin apple_sdk.sdk;
> +    ++ lib.optional stdenv.isDarwin [ apple_sdk.sdk apple_sdk.frameworks.CoreServices ];

fixed
