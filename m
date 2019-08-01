From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Thu, 01 Aug 2019 13:28:41 +0000
Message-ID: <65475.rc309695675@nixpkgs.nixlore.dev>
In-Reply-To: <65475.rc309091384@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev> <65475.rc309091384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#discussion_r309695675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cargo
> +    rustc
> +    git
> +    llvmPackages_8.libclang
> +    llvmPackages_8.clang
> +  ]
> +    ++ lib.optional pythonSupport python37Packages.cffi
> +    ++ lib.optional pythonSupport python37Packages.pytest

That should be correct only if I use `make check` as the `checkPhase` instead of the `rustPlatform`'s `buildRustPackage`, thanks. Please see my changes at the new PR: https://github.com/NixOS/nixpkgs/pull/65724
