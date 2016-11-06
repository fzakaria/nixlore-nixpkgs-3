From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtags: fix darwin build
Date: Sun, 06 Nov 2016 15:27:59 +0000
Message-ID: <20191.rc86688725@nixpkgs.nixlore.dev>
In-Reply-To: <20191.rc86669943@nixpkgs.nixlore.dev>
References: <20191@nixpkgs.nixlore.dev> <20191.rc86669943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20191#discussion_r86688725
X-GitHub-Login: periklis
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

@Ralith : I think that came from the following advice, by the author of these lines:
https://github.com/Andersbakken/rtags/#use-your-systems-version
