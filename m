From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: 4.2.0 -> 4.2.2 and fixing build
Date: Sat, 14 Sep 2019 01:41:56 +0000
Message-ID: <68728.rc324407805@nixpkgs.nixlore.dev>
In-Reply-To: <68728.patch.afc4110dac85@nixpkgs.nixlore.dev>
References: <68728@nixpkgs.nixlore.dev> <68728.patch.afc4110dac85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68728#discussion_r324407805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/setools/default.nix b/pkgs/os-specific/linux/setools/default.nix
> @@ -8,16 +8,16 @@ with python3.pkgs;
> [...]
> -    sha256 = "1bjwcvr6rjx79cdcvaxn68bdrnl4f2a8gnnqsngdxhkhwpddksjy";
> +    sha256 = "18kklv26dwm2fdjjzfflvxsq83b2svnwf4g18xq7wsfsri121a90";
>    };
>  
> -  nativeBuildInputs = [ bison flex swig ];
> +  nativeBuildInputs = [ cython ];
>    buildInputs = [ libsepol ];
>    propagatedBuildInputs = [ enum34 libselinux networkx ]

```suggestion
  propagatedBuildInputs = [ enum34 libselinux networkx setuptools ]
```
```
[nix-shell:~/.cache/nix-review/pr-68728]$ ./results/setools/bin/seinfo --help
Traceback (most recent call last):
  File "/nix/store/l2y3j9bqzd632p1asafxp6cs48ipd2wb-setools-4.2.2/bin/.seinfo-wrapped", line 22, in <module>
    import setools
  File "/nix/store/l2y3j9bqzd632p1asafxp6cs48ipd2wb-setools-4.2.2/lib/python3.7/site-packages/setools/__init__.py", line 76, in <module>
    from .infoflow import InfoFlowAnalysis
  File "/nix/store/l2y3j9bqzd632p1asafxp6cs48ipd2wb-setools-4.2.2/lib/python3.7/site-packages/setools/infoflow.py", line 23, in <module>
    import networkx as nx
  File "/nix/store/m0nlk8hwb1fd1dn1aaiwv09wqjmcgyxq-python3.7-networkx-2.2/lib/python3.7/site-packages/networkx/__init__.py", line 128, in <module>
    import networkx.drawing
  File "/nix/store/m0nlk8hwb1fd1dn1aaiwv09wqjmcgyxq-python3.7-networkx-2.2/lib/python3.7/site-packages/networkx/drawing/__init__.py", line 6, in <module>
    from . import nx_pydot
  File "/nix/store/m0nlk8hwb1fd1dn1aaiwv09wqjmcgyxq-python3.7-networkx-2.2/lib/python3.7/site-packages/networkx/drawing/nx_pydot.py", line 27, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'
```
