From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Wed, 28 Nov 2018 19:46:16 +0000
Message-ID: <51183.rc237234457@nixpkgs.nixlore.dev>
In-Reply-To: <51183.patch.a56fe056ece1@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev> <51183.patch.a56fe056ece1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#discussion_r237234457
X-GitHub-Login: matthewbauer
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

@ericson2314 Does this preserve the original condition? I'm confused as to whether you want the suffix when you have non-native deps or not?
