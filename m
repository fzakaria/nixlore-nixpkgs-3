From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Mon, 29 Oct 2018 19:22:32 +0000
Message-ID: <48721.rc229065046@nixpkgs.nixlore.dev>
In-Reply-To: <48721.patch.110f16e43ed4@nixpkgs.nixlore.dev>
References: <48721@nixpkgs.nixlore.dev> <48721.patch.110f16e43ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721#discussion_r229065046
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
> @@ -36,9 +36,7 @@ in stdenv.mkDerivation (rec {
>    nativeBuildInputs = [ cmake python ]
>      ++ stdenv.lib.optional enableManpages python.pkgs.sphinx;
>  
> -  buildInputs = [ libxml2 libffi ]
> -    # TODO(@Ericson2314): Remove next mass rebuild
> -    ++ stdenv.lib.optionals (stdenv.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform) [ libcxxabi ];
> +  buildInputs = [ libxml2 libffi ];

Oh for the record this is because `compiler-rt` is now built separately and `libcxxabi` was just needed for that. Overall on the LLVM side, tools and runtime libraries are never built in the same derivation, which is good.
