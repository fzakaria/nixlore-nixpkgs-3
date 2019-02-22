From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 22 Feb 2019 16:58:48 +0000
Message-ID: <55812.rc259427480@nixpkgs.nixlore.dev>
In-Reply-To: <55812.patch.728e17bfd1f2@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.patch.728e17bfd1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r259427480
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -92,6 +96,12 @@ let self = toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attr
>    doInstallCheck = doCheck;
>    installCheckInputs = checkInputs;
>  
> +  makeWrapperArgs = makeWrapperArgs ++ (lib.optionals manylinux1 [

This should be removed. There's no use case for linking to these libraries when building a Python package.
