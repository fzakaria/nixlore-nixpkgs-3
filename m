From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sourcehut.*: 2019.10.02
Date: Wed, 02 Oct 2019 17:02:35 +0000
Message-ID: <70255.rc330664676@nixpkgs.nixlore.dev>
In-Reply-To: <70255.rc330660124@nixpkgs.nixlore.dev>
References: <70255@nixpkgs.nixlore.dev> <70255.rc330660124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70255#discussion_r330664676
X-GitHub-Login: eadwu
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

The python packaging doesn't care about `doCheck`, it does it's own `setuptoolsCheckPhase` which runs unless a `checkPhase` is declared.
