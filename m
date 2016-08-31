From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rainbowstream: 1.3.3 -> 1.3.5
Date: Wed, 31 Aug 2016 00:33:33 +0000
Message-ID: <18136.patch.5af8e4b0017a@nixpkgs.nixlore.dev>
In-Reply-To: <18136@nixpkgs.nixlore.dev>
References: <18136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18136/commits/5af8e4b0017a297d5c34c2f305e7b8023cc7ce90
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rainbowstream/setup.patch  | 24 +++++++++++++++++
 pkgs/top-level/python-packages.nix            | 27 +++++++++++++++++--
 2 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/rainbowstream/setup.patch

diff --git a/pkgs/development/python-modules/rainbowstream/setup.patch b/pkgs/development/python-modules/rainbowstream/setup.patch
new file mode 100644
index 000000000000..55afa49a96e8
--- /dev/null
+++ b/pkgs/development/python-modules/rainbowstream/setup.patch
@@ -0,0 +1,24 @@
+diff --git a/setup.py b/setup.py
+index 07b5913..2b7b15e 100644
+--- a/setup.py
++++ b/setup.py
+@@ -24,15 +24,16 @@ install_requires = [
+ ]
+ 
+ # Default user (considers non virtualenv method)
+-user = os.environ.get('SUDO_USER', os.environ['USER'])
++user = os.environ.get('SUDO_USER', os.environ.get('USER', None))
+ 
+ # Copy default config if not exists
+ default = os.path.expanduser("~") + os.sep + '.rainbow_config.json'
+ if not os.path.isfile(default):
+     cmd = 'cp rainbowstream/colorset/config ' + default
+     os.system(cmd)
+-    cmd = 'chown ' + quote(user) + ' ' + default
+-    os.system(cmd)
++    if user:
++        cmd = 'chown ' + quote(user) + ' ' + default
++        os.system(cmd)
+     cmd = 'chmod 777 ' + default
+     os.system(cmd)
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1646b65fa96b..3acc996b0380 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13207,17 +13207,18 @@ in modules // {
 
   rainbowstream = buildPythonPackage rec {
     name = "rainbowstream-${version}";
-    version = "1.3.3";
+    version = "1.3.5";
 
     src = pkgs.fetchurl {
       url    = "mirror://pypi/r/rainbowstream/${name}.tar.gz";
-      sha256 = "08598slbn8sm2hjs0q1041fv7m56k2ky4q66rsihacjw0mg7blai";
+      sha256 = "0a8bs9g81ns47d4vaj5pfgw9zwbcp0nivlm5rps4dlb6qwvzni1w";
     };
 
     doCheck = false;
 
     patches = [
       ../development/python-modules/rainbowstream/image.patch
+      ../development/python-modules/rainbowstream/setup.patch
     ];
 
     postPatch = ''
@@ -13241,6 +13242,7 @@ in modules // {
     buildInputs = with self; [
       pkgs.libjpeg pkgs.freetype pkgs.zlib pkgs.glibcLocales
       pillow twitter pyfiglet requests2 arrow dateutil modules.readline pysocks
+      pocket
     ];
 
     meta = {
@@ -13251,6 +13253,27 @@ in modules // {
     };
   };
 
+  pocket = buildPythonPackage rec {
+    name = "pocket-${version}";
+    version = "0.3.6";
+
+    src = pkgs.fetchurl {
+      url    = "mirror://pypi/p/pocket/${name}.tar.gz";
+      sha256 = "1fc9vc5nyzf1kzmnrs18dmns7nn8wjfrg7br1w4c5sgs35mg2ywh";
+    };
+
+    buildInputs = with self; [
+      requests2
+    ];
+
+    meta = {
+      description = "Wrapper for the pocket API";
+      homepage    = "https://github.com/tapanpandita/pocket";
+      license     = licenses.bsd3;
+      maintainers = with maintainers; [ ericsagnes ];
+    };
+  };
+
   mistune = buildPythonPackage rec {
     version = "0.7.1";
     name = "mistune-${version}";
