From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 17:06:17 +0000
Message-ID: <64319.rc524428137@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524428137
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      # Note that -DCLING_INCLUDE_TESTS=ON causes the cling/tools targets to be built;
> +      # see cling/tools/CMakeLists.txt
> +      cmake .. \
> +        -DCMAKE_INSTALL_PREFIX=$out \
> +        -DCMAKE_BUILD_TYPE=Release \
> +        "-DLLVM_TARGETS_TO_BUILD=host;NVPTX" \
> +        -DLLVM_ENABLE_RTTI=ON \
> +        -DCLING_INCLUDE_TESTS=ON

This is already implemented in the generic setup hook of `cmake`, please use that
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh
The additional flags can be passed via `cmakeFlags`
