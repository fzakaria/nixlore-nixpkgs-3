From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idid: init at 2.1.0 Adds a new package idid to nixpkgs.
Date: Tue, 17 Sep 2019 15:08:59 +0000
Message-ID: <68968.patch.664fa9cae1c2@nixpkgs.nixlore.dev>
In-Reply-To: <68968@nixpkgs.nixlore.dev>
References: <68968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68968/commits/664fa9cae1c2fac07f809c84c3cd6db7c94cf9cc
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/idid/default.nix | 37 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/office/idid/default.nix

diff --git a/pkgs/applications/office/idid/default.nix b/pkgs/applications/office/idid/default.nix
new file mode 100644
index 000000000000..2747a433b61f
--- /dev/null
+++ b/pkgs/applications/office/idid/default.nix
@@ -0,0 +1,37 @@
+{ mkDerivation, haskellPackages, fetchFromGitHub, lib}:
+
+let
+  version = "2.1.0";
+in
+
+mkDerivation {
+  pname = "idid";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "dbalan";
+    repo = "idid";
+    rev = "v${version}";
+    sha256 = "0hgx8ygj159ymqfyfmbrilhf3fwfm3nsxfdbglkqbj89v14b652m";
+  };
+
+  isLibrary = false;
+  doCheck = true;
+
+  libraryToolDepends = with haskellPackages; [ hpack ];
+  libraryHaskellDepends = with haskellPackages; [ base ];
+  executableHaskellDepends = with haskellPackages; [
+                           base
+                           optparse-applicative
+                           time
+                           directory
+                           filepath
+  ];
+
+  preConfigure = "hpack";
+
+  description = "Tool to keep track of things done";
+  homepage = "https://github.com/dbalan/idid";
+  license = lib.licenses.bsd3;
+  maintainers = [ lib.maintainers.dbalan ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ba6e479366f..2a234c397dba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3886,6 +3886,8 @@ in
 
   icoutils = callPackage ../tools/graphics/icoutils { };
 
+  idid = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../applications/office/idid { });
+
   idutils = callPackage ../tools/misc/idutils { };
 
   idle3tools = callPackage ../tools/system/idle3tools { };
