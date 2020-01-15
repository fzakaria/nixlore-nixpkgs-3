From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 15 Jan 2020 22:37:22 +0000
Message-ID: <76349.rc367144468@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc367066939@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc367066939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367144468
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -454,17 +462,48 @@ stdenv.mkDerivation ({
> [...]
>      inherit pname version;
>  
>      compiler = ghc;
>  
> -
>      getBuildInputs = {
> -      inherit propagatedBuildInputs otherBuildInputs allPkgconfigDepends;
> -      haskellBuildInputs = isHaskellPartition.right;

note too that this exists:

https://github.com/NixOS/nixpkgs/blob/acadaa800b566f6237d12428044662e9ec942097/pkgs/development/haskell-modules/lib.nix#L315
