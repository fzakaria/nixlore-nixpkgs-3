From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] pythonPackages.py-gfm: -> 0.1.4
Date: Tue, 13 Nov 2018 21:44:39 +0000
Message-ID: <50328.patch.0e640e939424@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/0e640e93942454f0dc91d02113def34896d51256
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-gfm/default.nix           | 17 +++++++++++++++++
 pkgs/top-level/python-packages.nix              |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-gfm/default.nix

diff --git a/pkgs/development/python-modules/py-gfm/default.nix b/pkgs/development/python-modules/py-gfm/default.nix
new file mode 100644
index 000000000000..920872469b21
--- /dev/null
+++ b/pkgs/development/python-modules/py-gfm/default.nix
@@ -0,0 +1,17 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, markdown
+}:
+
+buildPythonPackage rec {
+  pname = "py-gfm";
+  version = "0.1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ef6750c579d26651cfd23968258b604228fd71b2a4e1f71dea3bea289e01377e";
+  };
+
+  buildInputs = [ markdown ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c94bb7e68dc..92f4f56ea8e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -520,6 +520,8 @@ in {
 
   py-cpuinfo = callPackage ../development/python-modules/py-cpuinfo { };
 
+  py-gfm = callPackage ../development/python-modules/py-gfm { };
+
   pydbus = callPackage ../development/python-modules/pydbus { };
 
   pydocstyle = callPackage ../development/python-modules/pydocstyle { };
