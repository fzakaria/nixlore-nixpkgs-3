From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 23:44:43 +0000
Message-ID: <40642.rc189131631@nixpkgs.nixlore.dev>
In-Reply-To: <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189131631
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -68,6 +69,10 @@ in
>  
>  assert editedCabalFile != null -> revision != null;
>  
> +# --enable-static does not work on windows. This is a bug in GHC.
> +# --enable-static will pass -staticlib to ghc, which only works for mach-o and elf.
> +assert hostPlatform.isWindows -> enableStaticLibraries = false;

two equal signs
