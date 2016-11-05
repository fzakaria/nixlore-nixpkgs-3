From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtags: fix darwin build
Date: Sat, 05 Nov 2016 17:39:34 +0000
Message-ID: <20191.rc86669943@nixpkgs.nixlore.dev>
In-Reply-To: <20191.patch.a9428f0c42da@nixpkgs.nixlore.dev>
References: <20191@nixpkgs.nixlore.dev> <20191.patch.a9428f0c42da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20191#discussion_r86669943
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -1,14 +1,20 @@
> [...]
> +  buildInputs = [ cmake llvmPackages.llvm openssl llvmPackages.clang emacs ]
> +    ++ lib.optional stdenv.isDarwin apple_sdk.sdk;
>  
>    preConfigure = ''
> -    export LIBCLANG_CXXFLAGS="-isystem ${llvmPackages.clang.cc}/include $(llvm-config --cxxflags)" \
> -           LIBCLANG_LIBDIR="${llvmPackages.clang.cc}/lib"
> +    export LIBCLANG_CXXFLAGS="-isystem ${llvmPackages.clang.cc}/include $(llvm-config --cxxflags) " \
> +

Why did this empty line get added? It breaks the export command, and therefore the build.
