From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Sat, 01 Dec 2018 09:56:34 +0000
Message-ID: <51183.rc238058556@nixpkgs.nixlore.dev>
In-Reply-To: <51183.rc237234457@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev> <51183.rc237234457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#discussion_r238058556
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -81,28 +81,22 @@ rec {
> [...]
>  
>        fixedOutputDrv = attrs ? outputHash;
>        noNonNativeDeps = builtins.length (depsBuildTarget ++ depsBuildTargetPropagated
>                                        ++ depsHostHost ++ depsHostHostPropagated
>                                        ++ buildInputs ++ propagatedBuildInputs
>                                        ++ depsTargetTarget ++ depsTargetTargetPropagated) == 0;
> -      runtimeSensativeIfFixedOutput = fixedOutputDrv -> !noNonNativeDeps;
> +      dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || stdenv.cc == null;

> sensative

-> "sensitive" !!

-----

Typo is no big deal, but thought I'd say something since it's the spelling also used for the variable name :crying_cat_face:  .
