From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 10 Apr 2018 18:42:09 +0000
Message-ID: <28029.rc180528359@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc180509554@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc180509554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r180528359
X-GitHub-Login: cstrahan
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

@Ericson2314  Overlap in what way? I think they're distinct uses (one to check for erroneous flags, the other to calculate the effective flags).
