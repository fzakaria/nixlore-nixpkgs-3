From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapbox: init at 0.18.0
Date: Sat, 07 Dec 2019 04:47:50 +0000
Message-ID: <75127.rc355100091@nixpkgs.nixlore.dev>
In-Reply-To: <75127.rc355085174@nixpkgs.nixlore.dev>
References: <75127@nixpkgs.nixlore.dev> <75127.rc355085174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75127#discussion_r355100091
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox/default.nix b/pkgs/development/python-modules/mapbox/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, uritemplate
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mapbox";
> +  version = "0.18.0";
> +
> +  src = fetchPypi {

this is what I would write:

```
{ lib, buildPythonPackage, fetchFromGitHub
, boto3
, cachecontrol
, iso3166
, polyline
, pytestCheckHook
, python-dateutil
, requests
, responses
, uritemplate
}:

buildPythonPackage rec {
  pname = "mapbox";
  version = "0.18.0";

  src = fetchFromGitHub {
    owner = "mapbox";
    repo = "mapbox-sdk-py";
    rev = version;
    sha256 = "123wsa4j11ps5pkjgylbmw4gnzh2vi22swgmvy50w26glkszh075";
  };

  propagatedBuildInputs = [ boto3 cachecontrol iso3166 python-dateutil requests polyline uritemplate ];

  checkInputs = [ pytestCheckHook responses ];

  meta = with lib; {
    homepage = https://github.com/mapbox/mapbox-sdk-py;
    license = licenses.mit;
    description = "Mapbox SDK for Python";
    longDescription = "Low-level client API for Mapbox web services.";
    maintainers = with maintainers; [ ersin ];
  };
}
```
