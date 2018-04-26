From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 17:07:21 +0000
Message-ID: <39464.rc184464217@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184418310@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184464217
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

`crossAttrs` is bad because we want to cross packages to have as little cross-specific behavior as possible. I *want* the awakward `++ stdenv.lib.optionals (hostPlatform != buildPlatform) ...` hijinkses there as a red-flag that things aren't as they should be. If you see how it is used in the wild, you will see that it indeed mask all sorts of nasty duplication and the like.

Now yes the `doCheck = hostPlatform = buildPlatform;` thing is very common, and less of a red flag, so my hope with the issue that once `config.doCheckByDefault` becomes on by default, those can just be emitted altogether. It's a trick to encode *just* this cross special-case by default to avoid needing to mess with `doCheck`. Until we are ready to turn on `config.doCheckByDefault`, I rather keep the existing behavior.

[Real real long term, install checks should be their own derivation so we can run regardless of cross.]
