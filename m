From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Wed, 31 Jul 2019 08:15:30 +0000
Message-ID: <65475.rc309091384@nixpkgs.nixlore.dev>
In-Reply-To: <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev> <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#discussion_r309091384
X-GitHub-Login: FRidh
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

this is typically a test dependency and should go to `checkInputs`
