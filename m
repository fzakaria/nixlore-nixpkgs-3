From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipdeptree: init at 0.13.2
Date: Wed, 11 Mar 2020 16:32:59 +0000
Message-ID: <82330.patch.efc11306ac14@nixpkgs.nixlore.dev>
In-Reply-To: <82330@nixpkgs.nixlore.dev>
References: <82330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82330/commits/efc11306ac14a330b23179f2522237d60b02866b
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipdeptree/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/pipdeptree/default.nix

diff --git a/pkgs/development/tools/pipdeptree/default.nix b/pkgs/development/tools/pipdeptree/default.nix
new file mode 100644
index 000000000000..78cd2b7049ff
--- /dev/null
+++ b/pkgs/development/tools/pipdeptree/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, python3Packages, fetchFromGitHub }:
+
+with python3Packages;
+
+buildPythonApplication rec {
+  pname = "pipdeptree";
+  version = "0.13.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f54a2388cfe3cbaa08f4702ee8957f0f3f0d6ff65899833ea57f12f2fc4ae0c1";
+  };
+ 
+  propagatedBuildInputs = [ pip setuptools ];
+
+  meta = with stdenv.lib; {
+    description = "Command line utility to show dependency tree of packages";
+    homepage = "https://github.com/naiquevin/pipdeptree";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2feb885ba5dd..38bc5bfed65c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9402,6 +9402,8 @@ in
     inherit pkgs lib;
   };
 
+  pipdeptree = callPackage ../development/tools/pipdeptree { };
+
   pipenv = callPackage ../development/tools/pipenv {};
 
   pipewire = callPackage ../development/libraries/pipewire {};
