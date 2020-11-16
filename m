From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 17:08:04 +0000
Message-ID: <64319.rc524430062@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524430062
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      cmake .. \
> +        -DCMAKE_INSTALL_PREFIX=$out \
> +        -DCMAKE_BUILD_TYPE=Release \
> +        "-DLLVM_TARGETS_TO_BUILD=host;NVPTX" \
> +        -DLLVM_ENABLE_RTTI=ON \
> +        -DCLING_INCLUDE_TESTS=ON
> +
> +      make -j8

The implementation of `buildPhase` in the stdenv does this for you
https://github.com/NixOS/nixpkgs/blob/a9a1423377ba23981361af583a648d00f44b74e6/pkgs/stdenv/generic/setup.sh#L1028
