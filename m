From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 28 Nov 2018 23:44:26 +0000
Message-ID: <50866.rc237305625@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc237302761@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc237302761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r237305625
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -59,28 +52,58 @@ stdenv.mkDerivation {
> [...]
> -                     "--default-linker=${targetPackages.stdenv.cc}/bin/cc" ]
> -                ++ optional (!withBundledLLVM) [ "--enable-llvm-link-shared" "--llvm-root=${llvmShared}" ]
> -                ++ optional (targets != []) "--target=${target}";
> +  configureFlags = let
> +    setHost = "--set=target.${stdenv.hostPlatform.config}";
> +    hostCC = "${buildPackages.stdenv.cc}/bin/cc";
> +    setTarget = "--set=target.${stdenv.targetPlatform.config}";
> +    targetCC = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc";

I can elaborate further e.g. on IRC, but you can look at the android and iOS cross prebuilt packages for an example of how this stage stuff works unencumbered by other details.
