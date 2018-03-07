From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 07 Mar 2018 00:27:10 +0000
Message-ID: <28029.rc172706308@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172706308
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -74,6 +74,11 @@ rec {
>      # TODO(@Ericson2314): Make this more modular, and not O(n^2).
>      let
>        supportedHardeningFlags = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ];
> +      defaultHardeningFlags = lib.remove "pie" supportedHardeningFlags;
> +      enabledHardeningOptions =
> +        if builtins.elem "all" hardeningDisable
> +        then []
> +        else lib.subtractLists hardeningDisable (defaultHardeningFlags ++ hardeningEnable);

Hopefully a little cleaner than before.
