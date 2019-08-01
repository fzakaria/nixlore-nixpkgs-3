From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Thu, 01 Aug 2019 17:15:27 +0000
Message-ID: <65724.rc309807069@nixpkgs.nixlore.dev>
In-Reply-To: <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r309807069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    pkgconfig
> +    cargo
> +    rustc
> +    git
> +    llvmPackages.libclang
> +    llvmPackages.clang
> +  ];
> +  checkInputs = []

no need to concatenate with an empty list. lib.optionals should suffice
```suggestion
  checkInputs =
```
