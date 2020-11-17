From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 02:24:22 +0000
Message-ID: <64319.rc524843098@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc524430062@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc524430062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524843098
X-GitHub-Login: thomasjm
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

Done
