From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnustep-libobjc2: initial commit
Date: Mon, 27 Jun 2016 17:26:05 +0000
Message-ID: <16556.patch.d7bad432a262@nixpkgs.nixlore.dev>
In-Reply-To: <16556@nixpkgs.nixlore.dev>
References: <16556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16556/commits/d7bad432a262130a2b0ba2fca7192da42da996cf
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/gnustep/libobjc2/default.nix     | 13 +++++++++++++
 pkgs/top-level/all-packages.nix                     |  3 +--
 2 files changed, 14 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix

diff --git a/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix b/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix
new file mode 100644
index 000000000000..5ac8a7df97ae
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix
@@ -0,0 +1,13 @@
+{stdenv, fetchFromGitHub, gobjc, cmake}:
+
+stdenv.mkDerivation rec {
+  name = "libobjc2-${version}";
+  version = "1.8.1";
+  src = fetchFromGitHub {
+    repo = "libobjc2";
+    owner = "gnustep";
+    rev = "v${version}";
+    sha256 = "12v9pjg97h56mb114cqd22q1pdwhmxrgdw5hal74ddlrhiq1nzvi";
+  };
+  buildInputs = [gobjc cmake];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e0789b560b..585d253d74f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4470,8 +4470,6 @@ in
     name = "gobjc";
     langObjC = true;
     langObjCpp = true;
-    langCC = false;
-    langC = false;
     profiledCompiler = false;
   });
 
@@ -10581,6 +10579,7 @@ in
   gnustep-make = callPackage ../development/tools/build-managers/gnustep/make {};
   gnustep-xcode = callPackage ../development/tools/build-managers/gnustep/xcode {};
   gnustep-base = callPackage ../development/tools/build-managers/gnustep/base {};
+  gnustep-libobjc2 = callPackage ../development/tools/build-managers/gnustep/libobjc2 {};
 
   devicemapper = self.lvm2;
 
