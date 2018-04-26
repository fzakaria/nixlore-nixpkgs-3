From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:40:32 +0000
Message-ID: <39464.rc184436453@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184419645@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184419645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184436453
X-GitHub-Login: oxij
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

See https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184435492.
