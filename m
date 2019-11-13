From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.authlib: init at 0.13
Date: Wed, 13 Nov 2019 20:57:13 +0000
Message-ID: <73290.rc345997377@nixpkgs.nixlore.dev>
In-Reply-To: <73290.rc345339810@nixpkgs.nixlore.dev>
References: <73290@nixpkgs.nixlore.dev> <73290.rc345339810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73290#discussion_r345997377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    pname = "Authlib";
> +    sha256 = "0280wizg0q721dg95d55il5dlmmdw4y28c5gg4dmb9kr8cc4l6j0";
> +  };
> +
> +  propagatedBuildInputs = [ cryptography requests ];
> +
> +  # no tests included
> +  doCheck = false;

the flask, django, and py3 directories seem to be more integration oriented. Here's how I would write this expression:

```
{ stdenv
, buildPythonPackage
, fetchFromGitHub
, pytest
, mock
, cryptography
, requests
}:

buildPythonPackage rec {
  version = "0.13";
  pname = "authlib";

  src = fetchFromGitHub {
    owner = "lepture";
    repo = pname;
    rev = "v${version}";
    sha256 = "1nv0jbsaqr9qjn7nnl55s42iyx655k7fsj8hs69652lqnfn5y3d5";
  };

  propagatedBuildInputs = [ cryptography requests ];

  # run unit tests
  checkInputs = [ pytest mock ];
  # source root needs to be on pythonpath due to test imports
  checkPhase = ''
    PYTHONPATH=$PWD:$PYTHONPATH pytest tests/{core,files}
  '';

  meta = with stdenv.lib; {
    homepage = https://github.com/lepture/authlib;
    description = "The ultimate Python library in building OAuth and OpenID Connect servers. JWS,JWE,JWK,JWA,JWT included.";
    maintainers = with maintainers; [ flokli ];
    license = licenses.bsd3;
  };
}```
