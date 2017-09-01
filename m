From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: fix hardening flags check
Date: Fri, 01 Sep 2017 07:42:40 +0000
Message-ID: <28806.rc136516276@nixpkgs.nixlore.dev>
In-Reply-To: <28806.patch.d70006c6d95d@nixpkgs.nixlore.dev>
References: <28806@nixpkgs.nixlore.dev> <28806.patch.d70006c6d95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28806#discussion_r136516276
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -47,15 +47,14 @@ rec {
> [...]
> -      "bindnow"
> -    ];
> -    in assert lib.all
> -      (flag: lib.elem flag allHardeningFlags)
> -      (hardeningEnable ++ hardeningDisable);
> -
>      let
> +      supportedHardeningFlags = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ];

@orivej It would be nice to add a comment about why you special-case "all". It took me a while to understand that "all" is only allowed in disable flags.
