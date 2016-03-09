From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Wed, 09 Mar 2016 19:08:38 +0000
Message-ID: <12141.c194456463@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-194456463
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. This example is nonsense, but should show the issue. Given

**default.nix**:
```
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    (pythonPackages.zc_buildout_nix.overrideDerivation(args: {
      postInstall = "";
      propagatedNativeBuildInputs = [
        (buildPythonPackage {
          name = "zc.recipe.egg-2.0.3";
          src = fetchurl {
            url = "https://pypi.python.org/packages/source/z/zc.recipe.egg/zc.recipe.egg-2.0.3.tar.gz";
            md5 = "69a8ce276029390a36008150444aa0b4";
          };
          propagatedBuildInputs = [
            pythonPackages.zc_buildout_nix
            pythonPackages.setuptools
          ];
          installPhase = pythonPackages.setuptools.installPhase;
          doCheck = false;
        })
      ];
    }))
  ];
}
```
**buildout.cfg**:
```
[buildout]
parts = zc.buildout
versions = versions

[zc.buildout]
recipe = zc.recipe.egg
eggs = zc.buildout

[versions]
setuptools = 18.2
zc.recipe.egg = 2.0.3
```
**Result**
```
$ nix-shell --run buildout
$ bin/buildout
Traceback (most recent call last):
  File "bin/buildout", line 9, in <module>
    import zc.buildout.buildout
ImportError: No module named zc.buildout.buildout
```
The default.nix setup zc_buildout_nix, which is just like buildout, but always prefers /nix/store-installed eggs found in its own PYTHONPATH. The buildout.cfg just creates bin/buildout-script, which only includes paths form nix-store. bin/buildout fails, because zc is a new style namespace package, which is not supported by sys.path-approach of zc.buildout.
