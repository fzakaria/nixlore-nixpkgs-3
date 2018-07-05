From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 12:36:22 +0000
Message-ID: <43017.rc200335234@nixpkgs.nixlore.dev>
In-Reply-To: <43017.rc200215137@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev> <43017.rc200215137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#discussion_r200335234
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.10.3-binary.nix b/pkgs/development/compilers/ghc/7.10.3-binary.nix
> @@ -15,6 +16,16 @@ let
>    libEnvVar = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin "DY"
>      + "LD_LIBRARY_PATH";
>  
> +  bootPackages = [

Wired in packages is a different thing: https://ghc.haskell.org/trac/ghc/wiki/Commentary/Libraries#CouplingtoGHC
