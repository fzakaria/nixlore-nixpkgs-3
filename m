From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pythonPackages.inflection: enable and add tests
Date: Thu, 30 Nov 2017 13:03:20 +0000
Message-ID: <32202.patch.741d9c8c2d55@nixpkgs.nixlore.dev>
In-Reply-To: <32202@nixpkgs.nixlore.dev>
References: <32202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202/commits/741d9c8c2d55ce812f8daf07c705804c937ee5c2
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inflection/default.nix     | 21 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 22 +++----------------
 2 files changed, 24 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/inflection/default.nix

diff --git a/pkgs/development/python-modules/inflection/default.nix b/pkgs/development/python-modules/inflection/default.nix
new file mode 100644
index 000000000000..f4b7a1f0fc78
--- /dev/null
+++ b/pkgs/development/python-modules/inflection/default.nix
@@ -0,0 +1,21 @@
+{ lib, fetchurl, buildPythonPackage, pytest } :
+
+buildPythonPackage rec {
+   version = "0.3.1";
+   name = "inflection-${version}";
+
+   src = fetchurl {
+     url= "mirror://pypi/i/inflection/${name}.tar.gz";
+     sha256 = "1jhnxgnw8y3mbzjssixh6qkc7a3afc4fygajhqrqalnilyvpzshq";
+   };
+
+   propagatedBuildInputs = [ pytest ];
+
+   meta = {
+     homepage = https://github.com/jpvanhal/inflection;
+     description = "A port of Ruby on Rails inflector to Python";
+     maintainers = with lib.maintainers; [ NikolaMandic ilya-kolpakov ];
+     license = lib.licenses.mit;
+   };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 379b3c8a9995..0df99e762b3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9709,25 +9709,6 @@ in {
     };
   };
 
-
-  inflection = buildPythonPackage rec {
-     version = "0.3.1";
-     name = "inflection-${version}";
-
-     src = pkgs.fetchurl {
-       url= "mirror://pypi/i/inflection/${name}.tar.gz";
-       sha256 = "1jhnxgnw8y3mbzjssixh6qkc7a3afc4fygajhqrqalnilyvpzshq";
-     };
-
-     disabled = isPy3k;
-
-     meta = {
-       homepage = https://github.com/jpvanhal/inflection;
-       description = "A port of Ruby on Rails inflector to Python";
-       maintainers = with maintainers; [ NikolaMandic ];
-     };
-  };
-
   influxdb = buildPythonPackage rec {
     name = "influxdb-4.0.0";
 
@@ -24456,6 +24437,9 @@ EOF
   ephem = callPackage ../development/python-modules/ephem { };
 
   jsondate = callPackage ../development/python-modules/jsondate { };
+
+  inflection = callPackage ../development/python-modules/inflection { };
+
 });
 
 in fix' (extends overrides packages)
