From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crystal: use llvm 10 exclusively
Date: Sun, 19 Apr 2020 11:40:33 +0000
Message-ID: <85445.rc410884775@nixpkgs.nixlore.dev>
In-Reply-To: <85445.patch.164dfe4b44de@nixpkgs.nixlore.dev>
References: <85445@nixpkgs.nixlore.dev> <85445.patch.164dfe4b44de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85445#discussion_r410884775
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -108,6 +108,8 @@ let
>        "all" "docs"
>      ];
>  
> +    LLVM_CONFIG = "${llvm}/bin/llvm-config";

Are you sure this is necessary? Crystal should be handling this for us.
