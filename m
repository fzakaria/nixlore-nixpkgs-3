From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages.pyswip: init at 0.2.9
Date: Wed, 27 Nov 2019 00:36:00 +0000
Message-ID: <72803.rc351046797@nixpkgs.nixlore.dev>
In-Reply-To: <72803.rc350996142@nixpkgs.nixlore.dev>
References: <72803@nixpkgs.nixlore.dev> <72803.rc350996142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72803#discussion_r351046797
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

```
[nix-shell:~/.cache/nix-review/pr-72803]$ nix-shell -p "with import ./nixpkgs {}; python37Packages.pyswip"
$ python
>>> from pyswip import Functor, Variable, Query, call
>>>
>>> assertz = Functor("assertz", 1)
>>> father = Functor("father", 2)
>>> call(assertz(father("michael","john")))
1
>>> call(assertz(father("michael","gina")))
1
>>> X = Variable()
>>>
>>> q = Query(father("michael",X))
>>> while q.nextSolution():
...      print("Hello,", X.value)
...
Hello, john
Hello, gina
>>> q.closeQuery()
```
