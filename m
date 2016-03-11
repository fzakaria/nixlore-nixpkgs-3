From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Fri, 11 Mar 2016 21:10:05 +0000
Message-ID: <12141.c195553439@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-195553439
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've played our with recursive pth loader, I'm getting closer but it still doesn't work.

```
diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 1fdbd4f..fa18a23 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -3,7 +3,7 @@
    (http://pypi.python.org/pypi/setuptools/), which represents a large
    number of Python packages nowadays.  */

-{ python, setuptools, unzip, wrapPython, lib, bootstrapped-pip
+{ python, setuptools, unzip, wrapPython, lib, bootstrapped-pip, recursivePthLoader
 , ensureNewerSourcesHook }:

 { name
@@ -68,7 +68,7 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
     ++ (lib.optional (lib.hasSuffix "zip" attrs.src.name or "") unzip);

   # propagate python/setuptools to active setup-hook in nix-shell
-  propagatedBuildInputs = propagatedBuildInputs ++ [ python setuptools ];
+  propagatedBuildInputs = [ recursivePthLoader ] ++ propagatedBuildInputs ++ [ python setuptools ];

   pythonPath = pythonPath;

diff --git a/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py b/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py
index 057e779..ccaf7f3 100644
--- a/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py
+++ b/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py
@@ -38,6 +38,8 @@ for path_idx, sitedir in enumerate(sys.path):
                     continue

                 if line.startswith(("import ", "import\t")):
+                    print line
+                    exec line
                     continue

                 line = line.rstrip()
```
