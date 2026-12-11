From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.11.4 and fix darwin tests
Date: Fri, 11 Dec 2026 07:20:45 +0000
Message-ID: <598884.rc4884456611@nixpkgs.nixlore.dev>
In-Reply-To: <598884.patch.054e0d6e4f1b@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev> <598884.patch.054e0d6e4f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#discussion_r4884456611
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211072045.o03SnfXRPzB_zsTDvUkr7mhfXcVHV34yyMOYoVbsZAA@z>

> diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
> @@ -84,14 +96,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      # flaky: concurrency bug depends on the builder cores
>      "--skip=parser_results_are_delivered_in_completion_order"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

Why are we still explicitly disabling tests when the upstream patch is already fetched?
