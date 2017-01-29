From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Proposal/fetchpypi generalized fetching from pypi
Date: Sun, 29 Jan 2017 18:01:08 +0000
Message-ID: <22257.rc98358795@nixpkgs.nixlore.dev>
In-Reply-To: <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev> <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257#discussion_r98358795
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -37,6 +37,20 @@ let
> [...]
> +  fetchPypiMirror = ({ name ? null , pname ? null, version ? null, kind, ext, sha256}:
> +    let
> +      _name = if name == null then "${pname}-${version}" else name;
> +      _pdrv = builtins.parseDrvName _name;
> +    in
> +      pkgs.fetchurl {
> +        inherit sha256;
> +        url = "mirror://pypiio/${kind}/${builtins.substring 0 1 _name}/${_pdrv.name}/${_name}${ext}";

this actually won't work in all cases :) I know your code should work, but I found out that there are many different ways how URL is generated on pypi.python.org. Also, the below code should make fetchSourceZip obsolete.

```nix
  fetchpypi = name: version: hash: pkgs.fetchurl {
      urls = [
        "https://pypi.python.org/packages/source/${builtins.substring 0 1 name}/${name}/${name}-${version}.tar.gz"
        "https://pypi.python.org/packages/source/${builtins.substring 0 1 name}/${name}/${pkgs.lib.toLower name}-${version}.tar.gz"
        "https://pypi.python.org/packages/source/${builtins.substring 0 1 name}/${name}/${name}-${version}.tgz"
        "https://pypi.python.org/packages/source/${builtins.substring 0 1 name}/${name}/${pkgs.lib.toLower name}-${version}.tgz"
        "https://pypi.python.org/packages/source/${builtins.substring 0 1 name}/${name}/${name}-${version}.zip"
        "https://pypi.python.org/packages/source/${builtins.substring 0 1 name}/${name}/${pkgs.lib.toLower name}-${version}.zip"
      ];
      md5 = "${hash}";
  };
```
