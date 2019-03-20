From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Wed, 20 Mar 2019 14:56:28 +0000
Message-ID: <56540.rc267382610@nixpkgs.nixlore.dev>
In-Reply-To: <56540.rc267300998@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.rc267300998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r267382610
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -11,6 +12,12 @@ let
>  
>    llvmShared = llvm_7.override { enableSharedLibraries = true; };
>    buildLlvmShared = buildPackages.llvm_7.override { enableSharedLibraries = true; };
> +
> +  llvm-config-host = writeShellScriptBin "llvm-config" ''
> +    exec ${buildLlvmShared}/bin/llvm-config "$@" \
> +      | sed 's|${buildLlvmShared}|${llvmShared}|g' \
> +      | sed 's|${buildLlvmShared.lib}|${llvmShared.lib}|g'

would I add something like `wrapLlvmConfig` to the `llvm` directory in `pkgs/development/compilers/llvm` and then add it to `pkgs/top-level/all-packages.nix`? or is there a more conventional way to add a 'global function' rather than a package?
