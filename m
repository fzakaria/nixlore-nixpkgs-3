From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] Delete python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:25 +0000
Message-ID: <76734.patch.d09654740696@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/d09654740696bdfc6ddadcf2d81ca84eaacaf6ce
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python_gettingStarted.md                  | 62 -------------------
 1 file changed, 62 deletions(-)
 delete mode 100644 doc/languages-frameworks/python_gettingStarted.md

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
deleted file mode 100644
index 9e5cdccedd1c..000000000000
--- a/doc/languages-frameworks/python_gettingStarted.md
+++ /dev/null
@@ -1,62 +0,0 @@
-This is a result from python.section.md and it has a lack of full explanation. For me its kinda reminder how to start. 
-
-1. Global installation of Python in `configuration.nix` in `environment.systemPackages` with e.g. `(python36.withPackages(ps: with ps; [ numpy ]))` here i chose python 3.6 any ohter version should work that way. 
-2. Create a nix expression like `python.nix` with all dependencies for Python: 
-
-```
-with import <nixpkgs> {};
-
-(python35.withPackages (ps: [ps.numpy ps.toolz])).env
-```
-
-3. Set up temporary Python environment with nix-shell: `$ nix-shell python.nix`
-4. Run/execute any python script in nix-shell: `$ nix-shell python.nix --run "python3 mypyscript.py" `
-
-Or try this as an alternative concept: 
-
-1. imperative pip in a virtualenv like in other OS: 
-```
-with import <nixpkgs> {};
-with python36Packages;
-
-stdenv.mkDerivation {
-  name = "impurePythonEnv";
-
-  src = null;
-
-  buildInputs = [
-    # these packages are required for virtualenv and pip to work:
-    #
-    python36Full
-    python36Packages.virtualenv
-    python36Packages.pip
-    # the following packages are related to the dependencies of your python
-    # project.
-    # In this particular example the python modules listed in the
-    # requirements.txt require the following packages to be installed locally
-    # in order to compile any binary extensions they may require.
-    #
-    taglib
-    openssl
-    git
-    libxml2
-    #libxslt #not available for python36
-    libzip
-    stdenv
-    zlib
-  ];
-
-  shellHook = ''
-    # set SOURCE_DATE_EPOCH so that we can use python wheels
-    SOURCE_DATE_EPOCH=$(date +%s)
-    virtualenv --no-setuptools venv
-    export PATH=$PWD/venv/bin:$PATH
-    pip install -r requirements.txt
-  '';
-}
-```
-2. run it `$ nix-shell "how_u_called_it.nix"`
-3. In a`requirements.txt` file list whatever python modules e.g. matplotlib, pandas
-4. Therefore you could look for packages e.g. numpy `$ nix-env -qa '.*numpy.*'`
-5. Exit `$ nix-shell` like Ctrl+D or type `$ exit`.
-6. Now u should be ready to have an easy imperativ venv with pip
