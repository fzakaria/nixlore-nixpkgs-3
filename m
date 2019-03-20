From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Wed, 20 Mar 2019 11:53:10 +0000
Message-ID: <56540.rc267300692@nixpkgs.nixlore.dev>
In-Reply-To: <56540.rc266184344@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.rc266184344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r267300692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -57,27 +52,67 @@ stdenv.mkDerivation {
> [...]
> +    "${setHost}.linker=${ccForHost}"
> +
> +    "${setBuild}.cxx=${cxxForBuild}"
> +    "${setHost}.cxx=${cxxForHost}"
> +  ] ++ optional (!withBundledLLVM) [
> +    "--enable-llvm-link-shared"
> +    "${setBuild}.llvm-config=${buildLlvmShared}/bin/llvm-config"
> +    "${setHost}.llvm-config=${buildLlvmShared}/bin/llvm-config"

Since there should be no arch-specific one could wrap around the llvm-config
and then just do `sed -e "s!${buildPackages.llvm}!${llvm}!"` on the output?
