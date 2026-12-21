From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Mon, 21 Dec 2026 18:15:34 +0000
Message-ID: <604408.rc5005847939@nixpkgs.nixlore.dev>
In-Reply-To: <604408.patch.34b212e09c86@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev> <604408.patch.34b212e09c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#discussion_r5005847939
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221181534.CRqAzj3iQe-C4aVwA0ZQ-Q2Y_jXJl0JjG0MmnV5u5rA@z>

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

```suggestion
      stdenv.hostPlatform.isStatic
```
wait, i just realized, `canExecute` like this is implicit with checks anyway, so you can just drop this (and then get rid of the *horrid* nixfmt formatting here :D). it's documentation enough to have it in `preCheck` instead of globally, imo
