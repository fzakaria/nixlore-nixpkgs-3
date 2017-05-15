From: "Sasha Delly" <shura.sdll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] serpent: init at 1.19
Date: Mon, 15 May 2017 14:34:33 +0000
Message-ID: <25804.patch.80483791d132@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804/commits/80483791d1327dbd2af54e7de451ee9cb36d1544
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/serpent/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/serpent/default.nix

diff --git a/pkgs/development/python-modules/serpent/default.nix b/pkgs/development/python-modules/serpent/default.nix
new file mode 100644
index 000000000000..232e21af5ff0
--- /dev/null
+++ b/pkgs/development/python-modules/serpent/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python
+}:
+
+buildPythonPackage rec {
+
+  name = "${pname}-${version}";
+  pname = "serpent";
+  version = "1.19";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1kh76xjkn9ilcjgipg4yai4gx6zhv2nrvbvm6pgp36c8gy1jqswl";
+  };
+
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "serializer for literal Python expressions";
+    homepage = https://github.com/irmen/Serpent;
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdll ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec600f6b5c79..ec5a6300687f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31346,7 +31346,9 @@ EOF
 
   distro = callPackage ../development/python-modules/distro { };
 
-  smart_open = callPackage ../development/python-modules/smart_open { };  
+  smart_open = callPackage ../development/python-modules/smart_open { };
+  
+  serpent = callPackage ../development/python-modules/serpent { };  
 
 });
 
