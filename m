From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 01:12:56 +0000
Message-ID: <43017.rc200215137@nixpkgs.nixlore.dev>
In-Reply-To: <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev> <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#discussion_r200215137
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.10.3-binary.nix b/pkgs/development/compilers/ghc/7.10.3-binary.nix
> @@ -15,6 +16,16 @@ let
>    libEnvVar = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin "DY"
>      + "LD_LIBRARY_PATH";
>  
> +  bootPackages = [

I agree my existing `bootPkgs` is not a good name, but as these are libraries built *with* GHC, but not necessary used to build GHC (e.g. cross compiling), I think I'd like something else. I think GHC calls these `wiredinPackages` in some places. @bgamari @angerman?
