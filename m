From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:33:40 +0000
Message-ID: <39464.rc184433788@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184418310@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184433788
X-GitHub-Login: Ericson2314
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

So still needs to be `doCheck = doCheck && (stdenv.hostPlatform == stdenv.buildPlatform);` for now, but `git grep 'doCheck = true; # not cross'` for what can be removed once we do `config.doCheckByDefault or true` (!).
