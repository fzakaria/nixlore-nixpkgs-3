From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildPythonPackage: rename overrideArgs
Date: Tue, 18 Sep 2018 16:52:29 +0000
Message-ID: <46842.patch.0cdd27fa6034@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842/commits/0cdd27fa6034631332d8933c966569cf739fe71d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow consistency between override functions for various
language-specific build functions.
---
 doc/languages-frameworks/python.section.md       |  6 +++---
 nixos/tests/common/letsencrypt/common.nix        |  2 +-
 pkgs/applications/editors/jupyter/default.nix    |  2 +-
 pkgs/applications/misc/khal/default.nix          |  2 +-
 pkgs/applications/misc/khard/default.nix         |  2 +-
 pkgs/applications/misc/octoprint/default.nix     |  6 +++---
 pkgs/applications/networking/flexget/default.nix |  4 ++--
 .../development/arduino/platformio/chrootenv.nix |  2 +-
 .../python-modules/celery/default.nix            |  2 +-
 .../tools/build-managers/conan/default.nix       |  8 ++++----
 pkgs/servers/home-assistant/appdaemon.nix        |  6 +++---
 pkgs/servers/home-assistant/default.nix          |  4 ++--
 pkgs/servers/isso/default.nix                    |  4 ++--
 pkgs/tools/admin/awscli/default.nix              |  2 +-
 pkgs/tools/misc/pubs/default.nix                 |  2 +-
 pkgs/tools/networking/linkchecker/default.nix    |  2 +-
 pkgs/tools/virtualization/awsebcli/default.nix   | 12 ++++++------
 pkgs/top-level/python-packages.nix               | 16 ++++++++--------
 18 files changed, 42 insertions(+), 42 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index b52b79c62d91..c0d63f16154f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -616,7 +616,7 @@ All parameters from `stdenv.mkDerivation` function are still supported. The foll
 
 ##### Overriding Python packages
 
-The `buildPythonPackage` function has a `overridePythonAttrs` method that
+The `buildPythonPackage` function has a `overrideArgs` method that
 can be used to override the package. In the following example we create an
 environment where we have the `blaze` package using an older version of `pandas`.
 We override first the Python interpreter and pass
@@ -628,7 +628,7 @@ with import <nixpkgs> {};
 (let
   python = let
     packageOverrides = self: super: {
-      pandas = super.pandas.overridePythonAttrs(old: rec {
+      pandas = super.pandas.overrideArgs(old: rec {
         version = "0.19.1";
         src =  super.fetchPypi {
           pname = "pandas";
@@ -894,7 +894,7 @@ with import <nixpkgs> {};
 (let
   python = let
     packageOverrides = self: super: {
-      pandas = super.pandas.overridePythonAttrs(old: {name="foo";});
+      pandas = super.pandas.overrideArgs(old: {name="foo";});
     };
   in pkgs.python35.override {inherit packageOverrides;};
 
diff --git a/nixos/tests/common/letsencrypt/common.nix b/nixos/tests/common/letsencrypt/common.nix
index 798a749f7f9b..e853cc11eb3f 100644
--- a/nixos/tests/common/letsencrypt/common.nix
+++ b/nixos/tests/common/letsencrypt/common.nix
@@ -15,7 +15,7 @@
     # Need to override the attribute used by simp_le, which is python3Packages
     python3Packages = (super.python3.override {
       packageOverrides = lib.const (pysuper: {
-        certifi = pysuper.certifi.overridePythonAttrs (attrs: {
+        certifi = pysuper.certifi.overrideArgs (attrs: {
           postPatch = (attrs.postPatch or "") + ''
             cat "${self.cacert}/etc/ssl/certs/ca-bundle.crt" \
               > certifi/cacert.pem
diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
index 2bca120c1deb..9710798ad91f 100644
--- a/pkgs/applications/editors/jupyter/default.nix
+++ b/pkgs/applications/editors/jupyter/default.nix
@@ -12,7 +12,7 @@ let
 in
 
 with python3.pkgs; toPythonModule (
-  notebook.overridePythonAttrs(oldAttrs: {
+  notebook.overrideArgs(oldAttrs: {
     makeWrapperArgs = ["--set JUPYTER_PATH ${jupyterPath}"];
   })
 )
diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index b94d067dd18d..034709b0e700 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -5,7 +5,7 @@ let
     packageOverrides = self: super: {
 
       # https://github.com/pimutils/khal/issues/780
-      python-dateutil = super.python-dateutil.overridePythonAttrs (oldAttrs: rec {
+      python-dateutil = super.python-dateutil.overrideArgs (oldAttrs: rec {
         version = "2.6.1";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
index 8ec4e7f06d16..8ecaafec3f82 100644
--- a/pkgs/applications/misc/khard/default.nix
+++ b/pkgs/applications/misc/khard/default.nix
@@ -5,7 +5,7 @@ let
     packageOverrides = self: super: {
 
       # https://github.com/pimutils/khal/issues/780
-      python-dateutil = super.python-dateutil.overridePythonAttrs (oldAttrs: rec {
+      python-dateutil = super.python-dateutil.overrideArgs (oldAttrs: rec {
         version = "2.6.1";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 41bc94a51300..80ad5d23e2ab 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -4,7 +4,7 @@ let
 
   pythonPackages = python2.pkgs.override {
     overrides = self: super: with self; {
-      backports_ssl_match_hostname = super.backports_ssl_match_hostname.overridePythonAttrs (oldAttrs: rec {
+      backports_ssl_match_hostname = super.backports_ssl_match_hostname.overrideArgs (oldAttrs: rec {
         version = "3.4.0.2";
         src = oldAttrs.src.override {
           inherit version;
@@ -12,7 +12,7 @@ let
         };
       });
 
-      flask = super.flask.overridePythonAttrs (oldAttrs: rec {
+      flask = super.flask.overrideArgs (oldAttrs: rec {
         version = "0.12.4";
         src = oldAttrs.src.override {
           inherit version;
@@ -63,7 +63,7 @@ let
         doCheck = false;
       };
 
-      pylru = super.pylru.overridePythonAttrs (oldAttrs: rec {
+      pylru = super.pylru.overrideArgs (oldAttrs: rec {
         version = "1.0.9";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index 6e1d008e0d36..feb6e526c876 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -13,7 +13,7 @@ let
   python' = python.override { inherit packageOverrides; };
 
   packageOverrides = self: super: {
-    sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {
+    sqlalchemy = super.sqlalchemy.overrideArgs (old: rec {
       version = "1.1.10";
       src = old.src.override {
         inherit version;
@@ -21,7 +21,7 @@ let
       };
     });
 
-    guessit = super.guessit.overridePythonAttrs (old: rec {
+    guessit = super.guessit.overrideArgs (old: rec {
       version = "2.1.4";
       src = old.src.override {
         inherit version;
diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
index 8f93a0b37721..58a21d203403 100644
--- a/pkgs/development/arduino/platformio/chrootenv.nix
+++ b/pkgs/development/arduino/platformio/chrootenv.nix
@@ -7,7 +7,7 @@ let
         packageOverrides = self: super: {
 
           # https://github.com/platformio/platformio-core/issues/349
-          click = super.click.overridePythonAttrs (oldAttrs: rec {
+          click = super.click.overrideArgs (oldAttrs: rec {
             version = "5.1";
             src = oldAttrs.src.override {
               inherit version;
diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index df260b3adb7d..7ba3356c913b 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -5,7 +5,7 @@
 let
 
   # Needed for celery
-  pytest_32 = pytest.overridePythonAttrs( oldAttrs: rec {
+  pytest_32 = pytest.overrideArgs( oldAttrs: rec {
     version = "3.2.5";
     src = oldAttrs.src.override {
       inherit version;
diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index 3725760c1d6c..39868106f671 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -2,28 +2,28 @@
 
 let newPython = python3.override {
   packageOverrides = self: super: {
-    distro = super.distro.overridePythonAttrs (oldAttrs: rec {
+    distro = super.distro.overrideArgs (oldAttrs: rec {
       version = "1.1.0";
       src = oldAttrs.src.override {
         inherit version;
         sha256 = "1vn1db2akw98ybnpns92qi11v94hydwp130s8753k6ikby95883j";
       };
     });
-    node-semver = super.node-semver.overridePythonAttrs (oldAttrs: rec {
+    node-semver = super.node-semver.overrideArgs (oldAttrs: rec {
       version = "0.2.0";
       src = oldAttrs.src.override {
         inherit version;
         sha256 = "1080pdxrvnkr8i7b7bk0dfx6cwrkkzzfaranl7207q6rdybzqay3";
       };
     });
-    astroid = super.astroid.overridePythonAttrs (oldAttrs: rec {
+    astroid = super.astroid.overrideArgs (oldAttrs: rec {
       version = "1.6.5";
       src = oldAttrs.src.override {
         inherit version;
         sha256 = "fc9b582dba0366e63540982c3944a9230cbc6f303641c51483fa547dcc22393a";
       };
     });
-    pylint = super.pylint.overridePythonAttrs (oldAttrs: rec {
+    pylint = super.pylint.overrideArgs (oldAttrs: rec {
       version = "1.8.4";
       src = oldAttrs.src.override {
         inherit version;
diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
index d921eee49cfc..5c3f55d1ae83 100644
--- a/pkgs/servers/home-assistant/appdaemon.nix
+++ b/pkgs/servers/home-assistant/appdaemon.nix
@@ -4,7 +4,7 @@ let
   python = python3.override {
     packageOverrides = self: super: {
 
-      aiohttp = super.aiohttp.overridePythonAttrs (oldAttrs: rec {
+      aiohttp = super.aiohttp.overrideArgs (oldAttrs: rec {
         version = "2.3.10";
         src = oldAttrs.src.override {
           inherit version;
@@ -12,7 +12,7 @@ let
         };
       });
 
-      yarl = super.yarl.overridePythonAttrs (oldAttrs: rec {
+      yarl = super.yarl.overrideArgs (oldAttrs: rec {
         version = "1.1.0";
         src = oldAttrs.src.override {
           inherit version;
@@ -20,7 +20,7 @@ let
         };
       });
 
-      aiohttp-jinja2 = super.aiohttp-jinja2.overridePythonAttrs (oldAttrs: rec {
+      aiohttp-jinja2 = super.aiohttp-jinja2.overrideArgs (oldAttrs: rec {
         version = "0.15.0";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 8503b53033cf..dc4decedd465 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -7,7 +7,7 @@
 , extraPackages ? ps: []
 
 # Override Python packages using
-# self: super: { pkg = super.pkg.overridePythonAttrs (oldAttrs: { ... }); }
+# self: super: { pkg = super.pkg.overrideArgs (oldAttrs: { ... }); }
 # Applied after defaultOverrides
 , packageOverrides ? self: super: { }
 
@@ -52,7 +52,7 @@ let
 
   mkOverride = attrname: version: sha256:
     self: super: {
-      ${attrname} = super.${attrname}.overridePythonAttrs (oldAttrs: {
+      ${attrname} = super.${attrname}.overrideArgs (oldAttrs: {
         inherit version;
         src = oldAttrs.src.override {
           inherit version sha256;
diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
index 9e8a9dc9ec60..f5973b999d50 100644
--- a/pkgs/servers/isso/default.nix
+++ b/pkgs/servers/isso/default.nix
@@ -2,7 +2,7 @@
 
 let python = python2.override {
   packageOverrides = self: super: {
-    misaka = super.misaka.overridePythonAttrs (old: rec {
+    misaka = super.misaka.overrideArgs (old: rec {
       version = "1.0.2";
       src = old.src.override {
         inherit version;
@@ -10,7 +10,7 @@ let python = python2.override {
       };
       propagatedBuildInputs = [ ];
     });
-    html5lib = super.html5lib.overridePythonAttrs (old: rec {
+    html5lib = super.html5lib.overrideArgs (old: rec {
       version = "0.9999999";
       src = old.src.override {
         inherit version;
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index ccd9f05a3351..7e9432653a88 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -7,7 +7,7 @@
 let
   py = python.override {
     packageOverrides = self: super: {
-      colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
+      colorama = super.colorama.overrideArgs (oldAttrs: rec {
         version = "0.3.7";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/tools/misc/pubs/default.nix b/pkgs/tools/misc/pubs/default.nix
index c9ab32035de4..b2c88751d5d6 100644
--- a/pkgs/tools/misc/pubs/default.nix
+++ b/pkgs/tools/misc/pubs/default.nix
@@ -4,7 +4,7 @@ let
   python3Packages = (python3.override {
     packageOverrides = self: super: {
       # https://github.com/pubs/pubs/issues/131
-      pyfakefs = super.pyfakefs.overridePythonAttrs (oldAttrs: rec {
+      pyfakefs = super.pyfakefs.overrideArgs (oldAttrs: rec {
         version = "3.3";
         src = self.fetchPypi {
           pname = "pyfakefs";
diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index 6e41de8999b9..4db8e36dbabd 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -4,7 +4,7 @@ let
   # see: https://github.com/linkcheck/linkchecker/issues/76
   python2Packages = (python2.override {
     packageOverrides = self: super: {   
-      requests = super.requests.overridePythonAttrs(oldAttrs: rec {
+      requests = super.requests.overrideArgs(oldAttrs: rec {
         version = "2.14.2";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
index b1693bd262fe..3dadbba55a97 100644
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ b/pkgs/tools/virtualization/awsebcli/default.nix
@@ -3,7 +3,7 @@ let
 
   localPython = python3.override {
     packageOverrides = self: super: {
-      cement = super.cement.overridePythonAttrs (oldAttrs: rec {
+      cement = super.cement.overrideArgs (oldAttrs: rec {
         version = "2.8.2";
         src = oldAttrs.src.override {
           inherit version;
@@ -11,7 +11,7 @@ let
         };
       });
 
-      colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
+      colorama = super.colorama.overrideArgs (oldAttrs: rec {
         version = "0.3.7";
         src = oldAttrs.src.override {
           inherit version;
@@ -19,7 +19,7 @@ let
         };
       });
 
-      pathspec = super.pathspec.overridePythonAttrs (oldAttrs: rec {
+      pathspec = super.pathspec.overrideArgs (oldAttrs: rec {
         version = "0.5.5";
         src = oldAttrs.src.override {
           inherit version;
@@ -27,7 +27,7 @@ let
         };
       });
 
-      requests = super.requests.overridePythonAttrs (oldAttrs: rec {
+      requests = super.requests.overrideArgs (oldAttrs: rec {
         version = "2.9.1";
         src = oldAttrs.src.override {
           inherit version;
@@ -35,7 +35,7 @@ let
         };
       });
 
-      semantic-version = super.semantic-version.overridePythonAttrs (oldAttrs: rec {
+      semantic-version = super.semantic-version.overrideArgs (oldAttrs: rec {
         version = "2.5.0";
         src = oldAttrs.src.override {
           inherit version;
@@ -43,7 +43,7 @@ let
         };
       });
 
-      tabulate = super.tabulate.overridePythonAttrs (oldAttrs: rec {
+      tabulate = super.tabulate.overrideArgs (oldAttrs: rec {
         version = "0.7.5";
         src = oldAttrs.src.override {
           inherit version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c5870b529c1..dbede091b5ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -36,17 +36,17 @@ let
   bootstrapped-pip = callPackage ../development/python-modules/bootstrapped-pip { };
 
   # Derivations built with `buildPythonPackage` can already be overriden with `override`, `overrideAttrs`, and `overrideDerivation`.
-  # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
+  # This function introduces `overrideArgs` and it overrides the call to `buildPythonPackage`.
   makeOverridablePythonPackage = f: origArgs:
     let
       ff = f origArgs;
       overrideWith = newArgs: origArgs // (if pkgs.lib.isFunction newArgs then newArgs origArgs else newArgs);
     in
       if builtins.isAttrs ff then (ff // {
-        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+        overrideArgs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
       })
       else if builtins.isFunction ff then {
-        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+        overrideArgs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
         __functor = self: ff;
       }
       else ff;
@@ -1138,7 +1138,7 @@ in {
 
   CommonMark = callPackage ../development/python-modules/commonmark { };
 
-  CommonMark_54 = self.CommonMark.overridePythonAttrs (oldAttrs: rec {
+  CommonMark_54 = self.CommonMark.overrideArgs (oldAttrs: rec {
     version = "0.5.4";
     src = oldAttrs.src.override {
       inherit version;
@@ -1582,7 +1582,7 @@ in {
 
   fudge = callPackage ../development/python-modules/fudge { };
 
-  fudge_9 = self.fudge.overridePythonAttrs (old: rec {
+  fudge_9 = self.fudge.overrideArgs (old: rec {
      version = "0.9.6";
 
      src = fetchPypi {
@@ -2326,7 +2326,7 @@ in {
   fusepy = callPackage ../development/python-modules/fusepy { };
 
   future = callPackage ../development/python-modules/future { };
-  future15 = self.future.overridePythonAttrs (old: rec {
+  future15 = self.future.overrideArgs (old: rec {
     name = "future-${version}";
     version = "0.15.2";
     src = fetchPypi {
@@ -2805,7 +2805,7 @@ in {
 
   msgpack-numpy = callPackage ../development/python-modules/msgpack-numpy {};
 
-  msgpack-python = self.msgpack.overridePythonAttrs {
+  msgpack-python = self.msgpack.overrideArgs {
     pname = "msgpack-python";
     postPatch = ''
       substituteInPlace setup.py --replace "TRANSITIONAL = False" "TRANSITIONAL = True"
@@ -6850,7 +6850,7 @@ in {
 
   sphinx = callPackage ../development/python-modules/sphinx { };
 
-  sphinx_1_2 = self.sphinx.overridePythonAttrs rec {
+  sphinx_1_2 = self.sphinx.overrideArgs rec {
     name = "sphinx-1.2.3";
     src = pkgs.fetchurl {
       url = "mirror://pypi/s/sphinx/sphinx-1.2.3.tar.gz";
