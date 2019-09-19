From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs86: Bump ghc-8.6 branch, fix build.
Date: Thu, 19 Sep 2019 01:19:57 +0000
Message-ID: <68989.rc325955505@nixpkgs.nixlore.dev>
In-Reply-To: <68989.patch.003ccaeaf079@nixpkgs.nixlore.dev>
References: <68989@nixpkgs.nixlore.dev> <68989.patch.003ccaeaf079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68989#discussion_r325955505
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/8.6/stage0.nix b/pkgs/development/compilers/ghcjs-ng/8.6/stage0.nix
> @@ -59,20 +59,21 @@
> [...]
> +      version = "8.6.5";
>        src = configuredSrc + /lib/ghc-api-ghcjs;
>        libraryHaskellDepends = [
>          array base binary bytestring containers deepseq directory filepath
>          ghc-boot ghc-boot-th ghc-heap ghci-ghcjs hpc process
>          template-haskell-ghcjs terminfo time transformers unix
>        ];
> +      libraryToolDepends = [ alex happy ];

Did you change this manually, or did `genStage0` do it?
