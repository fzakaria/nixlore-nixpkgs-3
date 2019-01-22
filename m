From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 15:29:27 +0000
Message-ID: <54425.rc249829217@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.cd878d09d9de@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.cd878d09d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249829217
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, gpgme, flake8, pytest, pytestcov, pep8-naming, pytest-ordering }:
> +
> +buildPythonPackage rec {
> +  pname = "pgpy";
> +  version = "0.4.3";
> +
> +  patches = [
> +    ./disable-failing-tests.patch

It might be possible that this is because `gpgme.version != 1.8.0` but I'm not having a lot of success overriding `gpgme` back to 1.8.0, whether from `toPythonModule` or `overridePythonAttrs`.
