From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: add prefix to pname
Date: Sun, 29 Mar 2020 10:46:49 +0000
Message-ID: <83656.rc399779273@nixpkgs.nixlore.dev>
In-Reply-To: <83656.patch.3b2d55b1ace7@nixpkgs.nixlore.dev>
References: <83656@nixpkgs.nixlore.dev> <83656.patch.3b2d55b1ace7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83656#discussion_r399779273
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -94,17 +93,17 @@
> [...]
>  
>    self = toPythonModule (stdenv.mkDerivation ((builtins.removeAttrs attrs [
> -    "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format"
> +    "pname" "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format"
>    ]) // {
>  
> -  name = namePrefix + name;
> +  pname = namePrefix + attrs.pname;

maybe better to check for `pname` and then prefix. Same with `name`.
