From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Fri, 26 Jan 2018 01:05:07 +0000
Message-ID: <28029.rc164012872@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r164012872
X-GitHub-Login: cstrahan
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

@Ericson2314 Regarding your comment [regarding `NIX_CC_WRAPPER_@infixSalt@_HARDENING_ENABLE`](https://github.com/NixOS/nixpkgs/pull/28029/files#r133272454), what's the appropriate thing to do here? Should I mostly leave this alone (the only change, perhaps, being a rename to `NIX_CC_WRAPPER_HARDENING_ENABLE`), and then have (per another one of your recommendations) the setupHook for the CC-wrapper use the `$NIX_CC_WRAPPER_HARDENING_ENABLE` when `$NIX_CC_WRAPPER_@infixSalt@_HARDENING_ENABLE` isn't defined? Curious what the exact logic should be here.
