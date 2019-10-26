From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.missingno: init at 0.4.2
Date: Sat, 26 Oct 2019 17:29:11 +0000
Message-ID: <71717.rc339308543@nixpkgs.nixlore.dev>
In-Reply-To: <71717.rc337760999@nixpkgs.nixlore.dev>
References: <71717@nixpkgs.nixlore.dev> <71717.rc337760999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71717#discussion_r339308543
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/missingno/default.nix b/pkgs/development/python-modules/missingno/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, seaborn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "missingno";
> +  version = "0.4.2";
> +
> +  src = fetchPypi {

the pypi package didn't contain tests, I would do:

```
{ lib
, buildPythonPackage
, fetchFromGitHub
, matplotlib
, scipy
, seaborn
, pytest
}:

buildPythonPackage rec {
  pname = "missingno";
  version = "0.4.2";

  src = fetchFromGitHub {
    owner = "ResidentMario";
    repo = pname;
    rev = version;
    sha256 = "0wxhj7qm2fcaiprdjfrx9p8nikc10qhivf7rzwi04r6mrzyi0i9x";
  };

  propagatedBuildInputs = [
    matplotlib
    scipy
    seaborn
  ];

  checkInputs = [ pytest ];
  checkPhase = ''
    pytest tests/util_tests.py -k 'not cutoff'
  '';

  meta = with lib; {
    description = "Missing data visualization module for Python.";
    homepage = https://github.com/ResidentMario/missingno;
    maintainers = with maintainers; [ msigl ];
    license = licenses.mit;
  };
}
```
