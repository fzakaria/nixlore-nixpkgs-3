From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] git-town: init at 7.2.0 use buildGoPackage
Date: Sun, 27 Jan 2019 21:37:11 +0000
Message-ID: <54732.patch.3705ba5612b9@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/3705ba5612b9f41b41c911b7d872d3e10098295d
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix | 36 ++++++++++++++++++----------
 pkgs/tools/misc/git-town/sha.nix     |  2 --
 pkgs/tools/misc/git-town/version.nix |  2 --
 3 files changed, 24 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/tools/misc/git-town/sha.nix
 delete mode 100644 pkgs/tools/misc/git-town/version.nix

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index 5e354229ebc5..f35c5ffc9eb4 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -1,18 +1,30 @@
-let 
-  sha_hash = (import ./sha.nix);
-  version = (import ./version.nix);
+{ stdenv, buildGoPackage, fetchFromGitHub }: 
+
+let
+  version = "7.2.0";
 in
+  buildGoPackage rec {
+    name = "git-town-${version}";
+    version = "7.2.0";
+
+    goPackagePath = "github.com/Originate/git-town";
+
+    src = fetchFromGitHub {
+      owner = "Originate";
+      repo = "git-town";
+      rev = "v${version}";
+      sha256 = "0hr0c6iya34lanfhsg9kj03l4ajalcfxkbn4bgwh0749smhi6mrj";
+    };
 
-{ stdenv, fetchurl, go}:
+    buildFlagsArray = ''
+    -ldflags=-X github.com/Originate/git-town/src/cmd.version=v${version} -X github.com/Originate/git-town/src/cmd.buildDate=nix
+    '';
 
-  stdenv.mkDerivation { 
-    name = "git-town-7.2.0";
-    builder = ./install.bash;
-    src = fetchurl {
-      url = https://github.com/Originate/git-town/archive/v7.2.0.tar.gz;
-      sha256 = sha_hash;
+    meta = {
+      description = "Generic, high-level git support for git-flow workflows";
+      homepage = http://www.git-town.com/;
+      maintainers = [ "Originate" "allonsy" ];
+      license = stdenv.lib.licenses.mit;
     };
-    go = go;
-    version = version;
   }
 
diff --git a/pkgs/tools/misc/git-town/sha.nix b/pkgs/tools/misc/git-town/sha.nix
deleted file mode 100644
index 4593fcb1b2df..000000000000
--- a/pkgs/tools/misc/git-town/sha.nix
+++ /dev/null
@@ -1,2 +0,0 @@
-"00zim9fp90bfpvagyq6di3s6v7f97azcrpxm8879ccj3jl8ysqh4"
-
diff --git a/pkgs/tools/misc/git-town/version.nix b/pkgs/tools/misc/git-town/version.nix
deleted file mode 100644
index a3a3dae2e03d..000000000000
--- a/pkgs/tools/misc/git-town/version.nix
+++ /dev/null
@@ -1,2 +0,0 @@
-"7.2.0"
-
