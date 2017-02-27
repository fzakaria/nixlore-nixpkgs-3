From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: add pyhepmc, graphviz; bump rootpy
Date: Mon, 27 Feb 2017 20:35:10 +0000
Message-ID: <23094.rc103305359@nixpkgs.nixlore.dev>
In-Reply-To: <23094.patch.ac51822ee838@nixpkgs.nixlore.dev>
References: <23094@nixpkgs.nixlore.dev> <23094.patch.ac51822ee838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23094#discussion_r103305359
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15341,6 +15402,25 @@ in {
>      };
>    };
>  
> +  graphviz = buildPythonPackage rec {
> +    name = "graphviz-${version}";
> +    version = "0.5.2";
> +    disable = isPy3k;

According to the [project page](https://github.com/xflr6/graphviz): “This package runs under Python 2.6, 2.7, and 3.3+”.

The [setup.py](https://github.com/xflr6/graphviz/blob/289f0ea41c9d1e1ff1b51225ba5a8820dc019c89/setup.py) has:

```python
        'Programming Language :: Python :: 2',
        'Programming Language :: Python :: 2.6',
        'Programming Language :: Python :: 2.7',
        'Programming Language :: Python :: 3',
        'Programming Language :: Python :: 3.3',
        'Programming Language :: Python :: 3.4',
        'Programming Language :: Python :: 3.5',
```

as classifiers.

Any reason to disable this derivation for python3?
