From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Tue, 12 Mar 2019 20:47:57 +0000
Message-ID: <56540.rc264877490@nixpkgs.nixlore.dev>
In-Reply-To: <56540.patch.839152809645@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.patch.839152809645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r264877490
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -57,27 +49,67 @@ stdenv.mkDerivation {
> [...]
> +    setBuild  = "--set=target.${stdenv.buildPlatform.config}";
> +    setTarget = "--set=target.${stdenv.targetPlatform.config}";
> +    ccForHost  = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> +    cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> +    ccForBuild  = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
> +    cxxForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
> +    ccForTarget  = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc";
> +    cxxForTarget = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++";

This looks wrong. /cc @ericson2314
