From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: update bootstrap 8.6.3 -> 8.6.5, add aarch64 support
Date: Sat, 21 Mar 2020 12:09:03 +0000
Message-ID: <83048.rc395987386@nixpkgs.nixlore.dev>
In-Reply-To: <83048.rc395975239@nixpkgs.nixlore.dev>
References: <83048@nixpkgs.nixlore.dev> <83048.rc395975239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83048#discussion_r395987386
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -24,27 +25,33 @@ let
> [...]
> -      sha256 = "1hbzk57v45176kxcx848p5jn5p1xbp2129ramkbzsk6plyhnkl3r";
> +      sha256 = "0s9188vhhgf23q3rjarwhbr524z6h2qga5xaaa2pma03sfqvvhfz";
>      };
>    }.${stdenv.hostPlatform.system}
>      or (throw "cannot bootstrap GHC on this platform"));
>  
>    nativeBuildInputs = [ perl ];
> +  propagatedBuildInputs = lib.optional stdenv.isAarch64 [ llvm ];

I believe I have found the answers.

GHC on non-x86 uses the LLVM codegen by default [citation needed]. When using the LLVM codegen, ghc needs llvm binaries on the path.

> You must install and have LLVM available on your `PATH` for the LLVM code generator to work. Specifically GHC needs to be able to call the `opt` and `llc` tools. 

-- (from [10.10.2. LLVM Code Generator (-fllvm)][ghc -fllvm])

[ghc -fllvm]: https://downloads.haskell.org/~ghc/8.6.5/docs/html/users_guide/codegens.html#llvm-code-generator-fllvm

> It seems strange that aarch64 would need this, but nothing else would. Additionally, why is this not needed for the non-bootstrap GHCs?

It turns out this is required for the non-bootstrap GHCs, and is already present in `propagatedBuildInputs` of, for example, ghc 8.8.3:
https://github.com/NixOS/nixpkgs/blob/bfb747aacf5bccf1609170839d63e519cf63ca0c/pkgs/development/compilers/ghc/8.8.3.nix#L193-L194

I've updated the branch to more closely resemble the non bootstrap GHC structure.
