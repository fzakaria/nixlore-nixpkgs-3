From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: fix hardening flags check
Date: Fri, 01 Sep 2017 10:11:31 +0000
Message-ID: <28806.rc136542717@nixpkgs.nixlore.dev>
In-Reply-To: <28806.rc136516276@nixpkgs.nixlore.dev>
References: <28806@nixpkgs.nixlore.dev> <28806.rc136516276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28806#discussion_r136542717
X-GitHub-Login: orivej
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

OK, bundled it with #28799: https://github.com/NixOS/nixpkgs/pull/28799/commits/818be0ba22c961f8c23952128b73bf561f30a1c4
