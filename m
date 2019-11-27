From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages.pyswip: init at 0.2.9
Date: Wed, 27 Nov 2019 00:31:20 +0000
Message-ID: <72803.rc351045724@nixpkgs.nixlore.dev>
In-Reply-To: <72803.rc350996142@nixpkgs.nixlore.dev>
References: <72803@nixpkgs.nixlore.dev> <72803.rc350996142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72803#discussion_r351045724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyswip/default.nix b/pkgs/development/python-modules/pyswip/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedNativeBuildInputs = [ swiProlog ];
> +  checkInputs = [ pytest pytestcov ];
> +  postFixup = ''
> +  set -o pipefail -o errexit
> +  path="$(python -c 'import pyswip.core; print(pyswip.core._path)')"
> +  home_dir="$(python -c 'import pyswip.core; print(pyswip.core.SWI_HOME_DIR)')"
> +  find $out -name core.py | xargs -n 1 sed -i "s:(_path, SWI_HOME_DIR) = _findSwipl():(_path, SWI_HOME_DIR) = ('$path', '$home_dir'):"

looking through their logic, _path -> libswipl.so and SWI_HOME_DIR -> PLBASE key of `swipl --dump-runtime-variables`. This is how i would write the expression, it seems to work:

```
{ lib
, buildPythonPackage
, fetchPypi
, pytestcov
, pytest
, swiProlog
}:

buildPythonPackage rec {
  pname = "pyswip";
  version = "0.2.9";

  src = fetchPypi {
    inherit pname version;
    sha256 = "4591414006340ad8f033f9f0ee4c4c9151cd5a309ed19741a9c79b9ffce8b58e";
  };

  checkInputs = [ pytest pytestcov ];
  postPatch = ''
    substituteInPlace pyswip/core.py \
      --replace "(_path, SWI_HOME_DIR) = _findSwipl()" "(_path, SWI_HOME_DIR) = ('${swiProlog}/lib/libswipl.so', '${swiProlog}/lib/swipl/')"
  '';

  meta = with lib; {
    description = "PySwip enables querying SWI-Prolog in your Python programs";
    homepage = https://github.com/yuce/pyswip;
    license = licenses.mit;
    maintainers = [ maintainers.catern ];
  };
}
```

but please also add tests (they aren't on pypi, use github)
