From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Wed, 24 Apr 2019 15:43:50 +0000
Message-ID: <60166.rc278192755@nixpkgs.nixlore.dev>
In-Reply-To: <60166.rc278188598@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev> <60166.rc278188598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#discussion_r278192755
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -53,9 +53,9 @@ in rec {
>        # Including it then would cause needless mass rebuilds.
>        #
>        # TODO(@Ericson2314): Make [ "build" "host" ] always the default.
> -      configurePlatforms ? lib.optionals
> +      configurePlatforms ? [ "build" ] ++ lib.optional
>          (stdenv.hostPlatform != stdenv.buildPlatform)
> -        [ "build" "host" ]
> +        "host"

I think it forced some cross-specific logic, even if both were the same. Don't want to go that far yet :).
