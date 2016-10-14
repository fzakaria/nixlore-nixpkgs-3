From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theme-vertex: revert package renaming
Date: Fri, 14 Oct 2016 18:02:44 +0000
Message-ID: <19553.patch.b59b353d4da8@nixpkgs.nixlore.dev>
In-Reply-To: <19553@nixpkgs.nixlore.dev>
References: <19553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19553/commits/b59b353d4da8061f41e0ddc2515147da88135aa0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/vertex/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix     | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/themes/vertex/default.nix b/pkgs/misc/themes/vertex/default.nix
index bbacfa2f5e5a..fe48bb14d40c 100644
--- a/pkgs/misc/themes/vertex/default.nix
+++ b/pkgs/misc/themes/vertex/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
-  pname = "vertex-theme";
+  pname = "theme-vertex";
   version = "20161009";
 
   src = fetchFromGitHub {
     owner = "horst3180";
-    repo = pname;
+    repo = "vertex-theme";
     rev = "c861918a7fccf6d0768d45d790a19a13bb23485e";
     sha256 = "13abgl18m04sj44gqipxbagpan4jqral65w59rgnhb6ldxgnhg33";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00b05fce30f8..a49f4a1a1822 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16181,7 +16181,7 @@ in
     in
       recurseIntoAttrs (lib.makeScope qt5.newScope merged);
 
-  vertex-theme = callPackage ../misc/themes/vertex { };
+  theme-vertex = callPackage ../misc/themes/vertex { };
 
   xfce = xfce4-12;
   xfce4-12 = recurseIntoAttrs (callPackage ../desktops/xfce { });
