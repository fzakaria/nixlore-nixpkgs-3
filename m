From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sourcehut.*: 2019.10.02
Date: Wed, 02 Oct 2019 19:36:56 +0000
Message-ID: <70255.rc330733510@nixpkgs.nixlore.dev>
In-Reply-To: <70255.rc330660124@nixpkgs.nixlore.dev>
References: <70255@nixpkgs.nixlore.dev> <70255.rc330660124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70255#discussion_r330733510
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
> @@ -30,9 +31,34 @@ buildPythonPackage rec {
> [...]
>    doCheck = false;
>  
> +  checkInputs = [
> +    pytest
> +    factory_boy
> +  ];
> +
> +  checkPhase = let

https://github.com/NixOS/nixpkgs/blob/65b1948be2f9e3ad0cc7544f8727d6f3c3f49c9f/pkgs/development/interpreters/python/mk-python-derivation.nix#L100-L101
