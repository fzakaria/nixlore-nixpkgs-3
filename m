From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 23:29:16 +0000
Message-ID: <39464.rc184234762@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184234762
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -85,6 +84,7 @@ toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
>    # Python packages don't have a checkPhase, only an installCheckPhase
>    doCheck = false;
>    doInstallCheck = doCheck;
> +  installCheckInputs = checkInputs;

Couldn't this be wrapped in a `lib.optionals`?
