From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Sat, 16 Mar 2019 15:35:05 +0000
Message-ID: <56540.rc266205067@nixpkgs.nixlore.dev>
In-Reply-To: <56540.rc266184344@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.rc266184344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r266205067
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

so when building under ARMv7 rust tries to call `llvm-config` to get the libs to link against. `buildLlvmShared` has an `llvm-config` that can run on the build system but the wrong shared libraries, while `llvm-config` is the opposite (wrong binary, right libs). Not sure why this problem doesn't show up on AArch64.
