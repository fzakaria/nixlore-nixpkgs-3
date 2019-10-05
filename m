From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sourcehut.*: 2019.10.02
Date: Sat, 05 Oct 2019 14:51:45 +0000
Message-ID: <70255.rc331749328@nixpkgs.nixlore.dev>
In-Reply-To: <70255.rc330660124@nixpkgs.nixlore.dev>
References: <70255@nixpkgs.nixlore.dev> <70255.rc330660124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70255#discussion_r331749328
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

The error isn't coming from the `installCheckPhase` and it seems they are just aliases to `doCheck` and `checkPhase`. Then depending on how the package is installed, other phases are added, in this specifically, the setuptools specific hooks [1] which in this case uses `preCheck`.

[1] https://github.com/NixOS/nixpkgs/blob/731c82a447d916e78f31642ad757a3ce8911f1ea/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh
