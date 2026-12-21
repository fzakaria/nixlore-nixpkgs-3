From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Mon, 21 Dec 2026 18:56:57 +0000
Message-ID: <604408.rc5006341219@nixpkgs.nixlore.dev>
In-Reply-To: <604408.rc5005847939@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev> <604408.rc5005847939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#discussion_r5006341219
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -115,7 +115,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  preCheck = "export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES";
> +  preCheck = ''
> +    export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES
> +  ''
> +  # The static SSL test runner needs the system linker to resolve libc symbols.
> +  +
> +    lib.optionalString
> +      (stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)

interesting, good to know
