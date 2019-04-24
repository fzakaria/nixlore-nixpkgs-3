From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Wed, 24 Apr 2019 15:36:43 +0000
Message-ID: <60166.rc278189395@nixpkgs.nixlore.dev>
In-Reply-To: <60166.patch.6d7c5150419f@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev> <60166.patch.6d7c5150419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#discussion_r278189395
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -226,14 +226,16 @@ in rec {
> [...]
> -          configureFlags = let inherit (lib) optional elem; in
> -            (/**/ if lib.isString configureFlags then [configureFlags]
> -             else if configureFlags == null      then []
> -             else                                     configureFlags)
> -            ++ optional (elem "build"  configurePlatforms) "--build=${stdenv.buildPlatform.config}"
> -            ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
> -            ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
> +          configureFlags = assert lib.isList configureFlags; configureFlags;

We should still allow strings and null here.
