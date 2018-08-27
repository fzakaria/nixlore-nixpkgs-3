From: "mgeisler" <mgeisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 09:53:00 +0000
Message-ID: <45497.rc212924128@nixpkgs.nixlore.dev>
In-Reply-To: <45497.patch.fe28a84920ba@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.patch.fe28a84920ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212924128
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "04s9qvx87ngfs3m91qsrmk0ll16s0ldrvlxjbg4y1ic4bgsjq3hj";
> +    inherit version;
> +  };
> +
> +  propagatedBuildInputs = [ setuptools wheel requests ];
> +
> +  prePatch = ''
> +    substituteInPlace setup.py --replace 'SETUPTOOLS_REQUIREMENT,' '"setuptools",'

I'm a little worried about this line -- which was part of the original derivation. The [`setup.py` file from pex][1] includes a `pex/version.py` file, which says:
```python
# NB: If we upgrade to setuptools>=34 pex's bootstrap code in `PEXBuilder` will need an update to
# include the `packaging` package in the `.bootstrap/` code since we use
# `packaging.specifiers.SpecifierSet` - indirectly - through `pkg_resources.Requirement.specifier`.
SETUPTOOLS_REQUIREMENT = 'setuptools>=20.3,<34.0'

WHEEL_REQUIREMENT = 'wheel>=0.26.0,<0.32.0'
```
The `SETUPTOOLS_REQUIREMENT` and `WHEEL_REQUIREMENT` variables are then used in `setup.py`. When we change the requirement to just `"setuptools"`, we get whatever version is in Nix -- version 40.0.0 at the moment. This sounds dangerous in light of the above comment.

Is there a normal approach in Nix to handle situations like this? I imagine one could package setuptools version 33 and have pex use that specific version?

[1]: https://github.com/pantsbuild/pex/blob/v1.4.5/setup.py
