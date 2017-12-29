From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Fri, 29 Dec 2017 19:11:35 +0000
Message-ID: <33158.rc159094260@nixpkgs.nixlore.dev>
In-Reply-To: <33158.patch.1ee61d8f2339@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev> <33158.patch.1ee61d8f2339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#discussion_r159094260
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -348,7 +348,9 @@ stdenv.mkDerivation ({
>  
>    passthru = passthru // {
>  
> -    inherit pname version;
> +    inherit pname version ghc;

I'd rather not export an attribute called `ghc` to denote the compiler. There are plenty of other Haskell compilers and even though we don't use them much now, we might in the future. Maybe this would better be called `compiler`?
