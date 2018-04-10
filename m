From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 10 Apr 2018 17:42:42 +0000
Message-ID: <28029.rc180509554@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r180509554
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -74,6 +74,11 @@ rec {
> [...]
>        supportedHardeningFlags = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ];
> +      defaultHardeningFlags = lib.remove "pie" supportedHardeningFlags;
> +      enabledHardeningOptions =
> +        if builtins.elem "all" hardeningDisable
> +        then []
> +        else lib.subtractLists hardeningDisable (defaultHardeningFlags ++ hardeningEnable);
>        # hardeningDisable additionally supports "all".
>        erroneousHardeningFlags = lib.subtractLists supportedHardeningFlags (hardeningEnable ++ lib.remove "all" hardeningDisable);

@cstrahan does this overlap with the `lib.subtractLists` above?
