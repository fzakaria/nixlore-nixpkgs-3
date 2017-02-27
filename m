From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: add pyhepmc, graphviz; bump rootpy
Date: Mon, 27 Feb 2017 20:30:49 +0000
Message-ID: <23094.rc103304412@nixpkgs.nixlore.dev>
In-Reply-To: <23094.patch.ac51822ee838@nixpkgs.nixlore.dev>
References: <23094@nixpkgs.nixlore.dev> <23094.patch.ac51822ee838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23094#discussion_r103304412
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15341,6 +15402,25 @@ in {
> [...]
>  
> +  graphviz = buildPythonPackage rec {
> +    name = "graphviz-${version}";
> +    version = "0.5.2";
> +    disable = isPy3k;
> +
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/01/98/8dec899491e4ac01a6fc8269e3b6dffd35421321b6858e21672489678fa8/graphviz-0.5.2.zip";

You could replace this with:

```
url = "mirror://pypi/g/graphviz/${name}.zip";
```
This makes updating the derivation easier singe changing the `version` attribute is enough to update the url as well.
