From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Fri, 18 May 2018 22:24:18 +0000
Message-ID: <39743.rc189405952@nixpkgs.nixlore.dev>
In-Reply-To: <39743.rc189403162@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.rc189403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r189405952
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/clang/default.nix b/pkgs/development/compilers/llvm/6/clang/default.nix
> @@ -19,7 +19,7 @@ let
>      nativeBuildInputs = [ cmake python ]
>        ++ stdenv.lib.optional enableManpages python.pkgs.sphinx;
>  
> -    buildInputs = [ libxml2 llvm ]
> +    buildInputs = [ libxml2 llvm compiler-rt ]

`compiler-rt` is needed to compile `clang`. For `clang` to compile other software, components of `compiler-rt` must exist in the locations set up by the `postInstall` script. AFAIK there is no other requirement for `compiler-rt` by downstream code, and `clang` does *not* support `compiler-rt` being installed to its own prefix.
