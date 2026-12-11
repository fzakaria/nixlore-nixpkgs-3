From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Fri, 11 Dec 2026 14:10:58 +0000
Message-ID: <598884.rc4888840079@nixpkgs.nixlore.dev>
In-Reply-To: <598884.rc4884456611@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev> <598884.rc4884456611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#discussion_r4888840079
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211141058.szdNphvgvlrhLbYOAxrbMCgrWVcicdv7NV_34J5mFXE@z>

> diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
> @@ -84,14 +96,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      # flaky: concurrency bug depends on the builder cores
>      "--skip=parser_results_are_delivered_in_completion_order"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

There are 3 failing tests. Your PR addressed one transient failure but did NOT fix these two failures. That leaves two `--skip`s remaining here.

Feel free to PR upstream and wait for merges.
