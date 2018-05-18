From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Fri, 18 May 2018 22:04:26 +0000
Message-ID: <39743.rc189403162@nixpkgs.nixlore.dev>
In-Reply-To: <39743.patch.16da44b5c115@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.patch.16da44b5c115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r189403162
X-GitHub-Login: Ericson2314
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

C below how I don't want clang to hard-reference know about `compiler-rt`, but if we have to do this `compller-rt` should be a `depsTargetTarget`, because programs emitted by clang, not clang itself, use `compiler-rt`.
