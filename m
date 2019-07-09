From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Tue, 09 Jul 2019 06:44:23 +0000
Message-ID: <64462.rc301418770@nixpkgs.nixlore.dev>
In-Reply-To: <64462.rc301351049@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.rc301351049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r301418770
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
> @@ -16,13 +17,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  buildInputs = [ pytest unittest2 ];
> +  patches = [ ./0001-graphviz_path.patch ];
> +
> +  postPatch =
> +    ''
> +    sed -i 's#NIX_GRAPHVIZ_PATH#"${pkgs.graphviz}/bin"#g' pydot_ng/__init__.py;

So, i took another stab at it, just adding a link to the dot executable after the wheel installation:

  New expression
```
$ cat pkgs/development/python-modules/pydot_ng/default.nix
{ stdenv
, buildPythonPackage
, fetchPypi
, pyparsing
, pytest
, unittest2
, pkgs
, mock
}:

buildPythonPackage rec {
  pname = "pydot_ng";
  version = "2.0.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
  };

  # executable is needed so it can be shelled commands
  postInstall = ''
    mkdir  $out/bin
    ln -s ${pkgs.graphviz}/bin/dot $out/bin/dot
  '';

  checkInputs = [ pytest unittest2 mock ];
  propagatedBuildInputs = [ pkgs.graphviz pyparsing ];

  checkPhase = "PATH=$PATH:$out/bin py.test test";

  meta = with stdenv.lib; {
    homepage = "https://pypi.python.org/pypi/pydot-ng";
    description = "Python 3-compatible update of pydot, a Python interface to Graphviz's Dot";
    license = licenses.mit;
    maintainers = [ maintainers.bcdarwin ];
  };

}
```
But it does work!
```
[23:30:06] jon@jon-desktop /home/jon/projects/nixpkgs (fix/644461-pydot_ng)
$ nix-shell -p 'with import ./. {}; pythonPackages.pydot_ng' --pure -p "with pythonPackages; [ pytest mock nose]"

[nix-shell:/home/jon/projects/nixpkgs]$ cd ../pydot-ng/
ChangeLog  LICENSE  MANIFEST.in  README.rst  appveyor.yml  docs  pydot_ng  requirements-conda.txt  setup.cfg  setup.py  test  test-requirements.txt  tox.ini

[nix-shell:/home/jon/projects/pydot-ng]$ pytest .
===================================================================================================================== test session starts =====================================================================================================================
platform linux2 -- Python 2.7.16, pytest-4.6.3, py-1.7.0, pluggy-0.12.0
rootdir: /home/jon/projects/pydot-ng
collected 330 items

test/test_graph_from_edges.py ..........................................................                                                                                                                                                                [ 17%]
test/test_pydot.py ......................................................................                                                                                                                                                               [ 38%]
test/test_rendering_dot_files.py ..........................................................................................................................................................................................................             [100%]

================================================================================================================= 330 passed in 57.28 seconds =================================================================================================================
```
Someone might be able to think of a better way of ensuring the dot executable is on the path, but I can't think of one :)
