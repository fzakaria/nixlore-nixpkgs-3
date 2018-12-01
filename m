From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Sat, 01 Dec 2018 19:51:47 +0000
Message-ID: <51183.rc238074743@nixpkgs.nixlore.dev>
In-Reply-To: <51183.rc237234457@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev> <51183.rc237234457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#discussion_r238074743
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

Notice that too! I also like dontAddHostSuffix because it's a little bit clearer on what is actually happening.
