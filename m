From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.matplotlib: put tests in separate output
Date: Tue, 25 Oct 2016 20:42:18 +0000
Message-ID: <19870.rc84996328@nixpkgs.nixlore.dev>
In-Reply-To: <19870.rc84995819@nixpkgs.nixlore.dev>
References: <19870@nixpkgs.nixlore.dev> <19870.rc84995819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19870#discussion_r84996328
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -69,13 +69,13 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled"] // {
> [...]
> +  postFixup = ''
>      wrapPythonPrograms
>    '' + lib.optionalString catchConflicts ''
>      # check if we have two packages with the same name in closure and fail
>      # this shouldn't happen, something went wrong with dependencies specs
>      ${python.interpreter} ${./catch_conflicts.py}
> -  '';
> +  '' + attrs.postFixup or '''';

yes, or maybe `+ optional hasattr "postFixup" attrs`
