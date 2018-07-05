From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 01:10:08 +0000
Message-ID: <43017.rc200215007@nixpkgs.nixlore.dev>
In-Reply-To: <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev> <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#discussion_r200215007
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
> @@ -31,13 +32,21 @@
>  }:
>  
>  let
> -  inherit (bootPkgs) ghc;

So e.g. this would be `inherit (bootPkgs) hscolour; bootCompiler = bootPkgs.compiler;`
