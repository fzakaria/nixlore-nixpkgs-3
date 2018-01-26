From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Fri, 26 Jan 2018 17:09:43 +0000
Message-ID: <28029.rc164167528@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc164012872@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc164012872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r164167528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -107,6 +119,8 @@ rec {
>              ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
>              ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
>  
> +        } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != []) {
> +          NIX_HARDENING_ENABLE = enabledHardeningOptions;

1. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/add-flags.sh#L7-L13 in there goes `NIX_CC_WRAPPER+HARDENING_ENABLE`.
2. this line becomes `NIX_CC_WRAPPER_HARDENING_ENABLE ..`

Now that there's a bintools wrapper too, we would have to do an analogous thing there with this plan. So OTOH if we want just one variable with both, then maybe we shouldn't add the `_CC_WRAPPER` to the name. *But*, no matter what we still want to do the infix salt.
