From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Fri, 14 Feb 2020 20:56:49 +0000
Message-ID: <79452.rc379640893@nixpkgs.nixlore.dev>
In-Reply-To: <79452.patch.cf724415cc65@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.patch.cf724415cc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r379640893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifconfig-parser/default.nix b/pkgs/development/python-modules/ifconfig-parser/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ifconfig-parser";
> +  version = "0.0.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12n52zqwwc2k8si74qlgx2c33mc9glnkx23gn55k2zqdv892ylbc";
> +  };

pypi sdist doesnt include tests, please pull from github and run unit tests. Important when bumping dependencies.

```
running egg_info
writing ifconfig_parser.egg-info/PKG-INFO
writing dependency_links to ifconfig_parser.egg-info/dependency_links.txt
writing top-level names to ifconfig_parser.egg-info/top_level.txt
reading manifest file 'ifconfig_parser.egg-info/SOURCES.txt'
writing manifest file 'ifconfig_parser.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
derivation '/nix/store/z2p3y5y32msdd1w82kgncrdnx1cdc3gr-python3.7-ifconfig-parser-0.0.5.drv'
```
