From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: #40929 take 2
Date: Wed, 23 May 2018 14:45:09 +0000
Message-ID: <40996.rc190275836@nixpkgs.nixlore.dev>
In-Reply-To: <40996.patch.10b76a4caba0@nixpkgs.nixlore.dev>
References: <40996@nixpkgs.nixlore.dev> <40996.patch.10b76a4caba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40996#discussion_r190275836
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.2.nix b/pkgs/development/compilers/ghc/8.0.2.nix
> @@ -151,10 +164,11 @@ stdenv.mkDerivation rec {
> [...]
>    stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!targetPlatform.isDarwin) "--keep-file-symbols";
>  
> -  # zsh and other shells are smart about `{ghc}` but bash isn't, and doesn't
> -  # treat that as a unary `{x,y,z,..}` repetition.
>    postInstall = ''
> -    paxmark m $out/lib/${name}/bin/${if targetPlatform != hostPlatform then "ghc" else "{ghc,haddock}"}
> +    for bin in "$out"/lib/${name}/bin/*; do
> +      isELF "$bin" || continue

This should fix the build failure.
