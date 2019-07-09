From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Tue, 09 Jul 2019 09:19:17 +0000
Message-ID: <64462.rc301482425@nixpkgs.nixlore.dev>
In-Reply-To: <64462.rc301351049@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.rc301351049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r301482425
X-GitHub-Login: cdyson37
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

EDIT: Crossed in-flight with FRidh

It makes the tests pass, but I don't think it works in general. If I try your expression:
```
$ cat > pkgs/development/python-modules/pydot_ng/default.nix
...
<EOF>
$ nix-build -E 'with import ./. {}; python37.withPackages (p: [p.pydot_ng])'
$ ./result/bin/python -c "import pydot_ng; print (pydot_ng.find_graphviz())"
None
```
It can't find `dot` because even though it is inside `result/bin`, that's not in `$PATH`. So the tests will pass, however the module will not work in practice unless you happen to have `dot` in your path anyway, I think. For comparison if you manually set `$PATH` when you import then it works:
```
PATH=result/bin ./result/bin/python -c "import pydot_ng; print (pydot_ng.find_graphviz())"
{'dot': 'result/bin/dot', 'twopi': '', 'neato': '', 'circo': '', 'fdp': '', 'sfdp': ''}
```
