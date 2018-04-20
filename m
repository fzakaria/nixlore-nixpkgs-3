From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.effect: init -> 0.11.0
Date: Fri, 20 Apr 2018 09:34:45 +0000
Message-ID: <39214.patch.101d1d118d28@nixpkgs.nixlore.dev>
In-Reply-To: <39214@nixpkgs.nixlore.dev>
References: <39214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39214/commits/101d1d118d28b368a2de4246bfce4bf3151c51f0
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/effect/default.nix         | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/effect/default.nix

diff --git a/pkgs/development/python-modules/effect/default.nix b/pkgs/development/python-modules/effect/default.nix
new file mode 100644
index 000000000000..d5fdf2d3f85d
--- /dev/null
+++ b/pkgs/development/python-modules/effect/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, attrs
+, six
+}:
+let
+
+version = "0.11.0";
+pname = "effect";
+
+in
+buildPythonPackage {
+  inherit version pname;                      
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1q75w4magkqd8ggabhhzzxmxakpdnn0vdg7ygj89zdc9yl7561q6";
+  };
+  propagatedBuildInputs = [
+    six
+    attrs
+  ];
+  doCheck = false;
+  meta = with lib; {
+    description = "pure effects for Python";
+    homepage = https://github.com/python-effect/effect;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7868f7d7ff06..c086c14e303e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5180,6 +5180,7 @@ in {
     };
   };
 
+  effect = callPackage ../development/python-modules/effect {};
 
   elpy = buildPythonPackage rec {
     name = "elpy-${version}";
