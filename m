From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Mon, 05 Aug 2019 15:38:44 +0000
Message-ID: <65724.rc310667451@nixpkgs.nixlore.dev>
In-Reply-To: <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310667451
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgconfig
> +    cargo
> +    rustc
> +    git
> +    llvmPackages.libclang
> +    llvmPackages.clang
> +  ];

should fix @worldofpeace comment
```suggestion
  ] ++ lib.optionals pythonSupport [ pythonPackages.setuptools ];
```
