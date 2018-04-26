From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:38:19 +0000
Message-ID: <39464.rc184435492@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184418310@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184435492
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -120,34 +127,47 @@ rec {
>          ]
>        ];
>  
> +      # When cross-compiling checks need to be enabled explicitly via crossAttrs
> +      doCheck' = if stdenv.hostPlatform == stdenv.buildPlatform
> +                 then doCheck
> +                 else attrs.crossAttrs.doCheck or false;

Well, maybe it is to be removed, but I do want this. Without this you would have to write `doCheck = hostPlatform == buildPlatform;` instead of `doCheck = true` in every single expression. I think having `crossAttrs` makes sense.

It is merged with `attrs`, but it is still passed in, so in cross drv `doCheck'` will inspect that one.
