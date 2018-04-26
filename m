From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 14:55:07 +0000
Message-ID: <39464.rc184419645@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184419645
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -46,11 +49,13 @@ rec {
>          (stdenv.hostPlatform != stdenv.buildPlatform)
>          [ "build" "host" ]
>  
> +    # TODO(@Ericson2314): Make unconditional / resolve #33599
>      # Check phase
> -    , doCheck ? false
> +    , doCheck ? config.doCheckByDefault or false

If you do `config.doCheckByDefault or false && stdenv.hostPlatform == stdenv.buildPlatform`, we're one step closer to no mangling the value in a cross-specific way.
