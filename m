From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/python: add pytest-bdd module.
Date: Sat, 02 Nov 2019 00:39:13 +0000
Message-ID: <72495.rc341790512@nixpkgs.nixlore.dev>
In-Reply-To: <72495.rc341779803@nixpkgs.nixlore.dev>
References: <72495@nixpkgs.nixlore.dev> <72495.rc341779803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72495#discussion_r341790512
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1v5dazwmsz2rvhbwg1i4y9qnn0ch1yzflca9c7n93sq2f2603xiy";
> +  };
> +
> +  propagatedBuildInputs = [ glob2 Mako parse parse-type py pytest six ];
> +
> +  # Tests require extra dependencies
> +  doCheck = false;

no... `doCheck = false;` will make it skip the checkPhase entirely

Here's how i would do this expression:
```
{ stdenv, buildPythonPackage, fetchFromGitHub
, execnet
, glob2
, Mako
, mock
, parse
, parse-type
, py
, pytest
, six
}:

buildPythonPackage rec {
  pname = "pytest-bdd";
  version = "3.2.1";

  # tests are not included in pypi tarball
  src = fetchFromGitHub {
    owner = "pytest-dev";
    repo = pname;
    rev = version;
    sha256 = "02y28l5h1m9grj54p681qvv7nrhd7ly9jkqdchyw4p0lnmcmnsrd";
  };

  propagatedBuildInputs = [ glob2 Mako parse parse-type py pytest six ];

  checkInputs = [ execnet mock pytest ];
  checkPhase = ''
    pytest
  '';

  meta = with stdenv.lib; {
    description = "BDD library for the py.test runner";
    homepage = https://github.com/pytest-dev/pytest-bdd;
    license = licenses.mit;
    maintainers = with maintainers; [ jm2dev ];
  };
}
```
