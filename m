From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yq: 2.8.1 -> 2.9.2
Date: Mon, 04 May 2020 20:09:20 +0000
Message-ID: <73424.r405309459@nixpkgs.nixlore.dev>
In-Reply-To: <73424@nixpkgs.nixlore.dev>
References: <73424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73424#pullrequestreview-405309459
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Run tests. Tested working with 

```nix
{ lib, buildPythonApplication, fetchPypi, pyyaml, xmltodict, jq, argcomplete, flake8, coverage, pytest, toml }:

buildPythonApplication rec {
  pname = "yq";
  version = "2.10.0";

  propagatedBuildInputs = [ pyyaml xmltodict jq argcomplete ];

  doCheck = true;

  checkInputs = [
    pytest
    coverage
    flake8
    jq
    toml
  ];

  checkPhase = ''
    pytest ./test/test.py
  '';
...
```
and
```nix
  yq = callPackage ../development/tools/yq {
    inherit (python3Packages) buildPythonApplication fetchPypi pyyaml xmltodict argcomplete pytest flake8 coverage toml;
  };
```

I recommend breaking arguments into one line per arg for appearance.
