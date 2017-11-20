From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.autoflake: init at 1.0
Date: Mon, 20 Nov 2017 22:58:28 +0000
Message-ID: <31879.patch.d4324d7fc213@nixpkgs.nixlore.dev>
In-Reply-To: <31879@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879/commits/d4324d7fc213b2bb5d2c7c03444addf69f6ab086
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autoflake/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/autoflake/default.nix

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
new file mode 100644
index 000000000000..706479df142c
--- /dev/null
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, pyflakes }:
+
+buildPythonPackage rec {
+  pname = "autoflake";
+  version = "1.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12k4v8w7awqp83j727y0iwcbjqj3ccvbai7c9m0wgbmq5xkvav8a";
+  };
+
+  propagatedBuildInputs = [ pyflakes ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/myint/autoflake;
+    description = "A simple program which removes unused imports and unused variables as reported by pyflakes";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yuriaisaka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f5f878e6973f..d381b7d0ab87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -661,6 +661,8 @@ in {
     };
   };
 
+  autoflake = callPackage ../development/python-modules/autoflake { };
+
   autopep8 = callPackage ../development/python-modules/autopep8 { };
 
   av = buildPythonPackage rec {
