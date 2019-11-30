From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size, more robust runtime
Date: Sat, 30 Nov 2019 00:56:36 +0000
Message-ID: <74682.rc352259753@nixpkgs.nixlore.dev>
In-Reply-To: <74682.patch.aa2c03f1cefe@nixpkgs.nixlore.dev>
References: <74682@nixpkgs.nixlore.dev> <74682.patch.aa2c03f1cefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74682#discussion_r352259753
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -95,16 +96,27 @@ let
>        "--single-module" # needed for deterministic builds
>      ];
>  
> +    # This makes sure we don't keep depending on the previous version of
> +    # crystal used to build this one.
> +    CRYSTAL_LIBRARY_PATH = "${placeholder "out"}/lib/crystal";

Nice catch!!
