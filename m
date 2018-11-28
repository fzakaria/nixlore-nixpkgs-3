From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Wed, 28 Nov 2018 19:51:03 +0000
Message-ID: <51183.rc237236425@nixpkgs.nixlore.dev>
In-Reply-To: <51183.rc237234457@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev> <51183.rc237234457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#discussion_r237236425
X-GitHub-Login: Ericson2314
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

Yeah sorry my original booleans are a bit obtuse because I also wanted to use this to make a warning saying fixed-output derivations shouldn't have run-time deps.

In the case that they do, the suffix should appear because the run-time deps make the derivation host-sensative.
