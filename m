From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydot_ng: moving pytest and mock to checkInputs
Date: Mon, 19 Aug 2019 18:55:55 +0000
Message-ID: <66925.r276750978@nixpkgs.nixlore.dev>
In-Reply-To: <66925@nixpkgs.nixlore.dev>
References: <66925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66925#pullrequestreview-276750978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I would do this:

top-level/python-package.nix
```
  pydot_ng = callPackage ../development/python-modules/pydot_ng { graphviz = pkgs.graphviz; };
```

python-modules/pydot_ng/default.nix (puts graphviz on PATH for checkPhase)
```
{ stdenv, buildPythonPackage, fetchPypi, isPy27
, graphviz
, mock
, pyparsing
, pytest
, unittest2
}:

buildPythonPackage rec {
  pname = "pydot_ng";
  version = "2.0.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
  };

  propagatedBuildInputs = [ graphviz pyparsing ];

  checkInputs = [
    graphviz
    mock
    pytest
  ] ++ stdenv.lib.optionals isPy27 [ unittest2];

  checkPhase = ''
    py.test
  '';

  meta = with stdenv.lib; {
    homepage = "https://pypi.python.org/pypi/pydot-ng";
    description = "Python 3-compatible update of pydot, a Python interface to Graphviz's Dot";
    license = licenses.mit;
    maintainers = [ maintainers.bcdarwin ];
  };

}
```
