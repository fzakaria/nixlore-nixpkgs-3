From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Mon, 18 Mar 2019 19:39:15 +0000
Message-ID: <56540.rc266609308@nixpkgs.nixlore.dev>
In-Reply-To: <56540.rc266184344@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.rc266184344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r266609308
X-GitHub-Login: illegalprime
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

Maybe a shim `llvm-config` script should be introduced, this is similar to meta-amd's: https://git.yoctoproject.org/cgit/cgit.cgi/meta-amd/tree/common/recipes-core/llvm/files/0001-llvm-config-allow-overriding-libdir-through-cmdline.patch?h=sumo
