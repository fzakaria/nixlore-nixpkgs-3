From: "Chetan Taralekar" <chetant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added afpfs-ng to nixpgs
Date: Sat, 11 Apr 2015 20:36:00 +0000
Message-ID: <7324.patch.45fa74cd9ec3@nixpkgs.nixlore.dev>
In-Reply-To: <7324@nixpkgs.nixlore.dev>
References: <7324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7324/commits/45fa74cd9ec3c7b422d48d0e45a2c3f197a49e3a
X-GitHub-Login: chetant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/afpfs-fuse/default.nix | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/filesystems/afpfs-fuse/default.nix

diff --git a/pkgs/tools/filesystems/afpfs-fuse/default.nix b/pkgs/tools/filesystems/afpfs-fuse/default.nix
new file mode 100644
index 000000000000..a27699b37842
--- /dev/null
+++ b/pkgs/tools/filesystems/afpfs-fuse/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchgit, libgcrypt, gmp, readline, fuse }:
+
+stdenv.mkDerivation rec {
+  name = "afpfs-ng-fuse-0.8.2";
+
+  src = fetchgit {
+    url = "https://github.com/chetant/afpfs-ng.git";
+    rev="1a766be39e9f4850c56220d2b18faf506c8baae1";
+    sha256 = "24f246f4f695afef607ce7d262de6e13662debe0af7fd7aa0ae2bc72844209b7";
+  };
+
+  buildInputs = [ libgcrypt gmp readline fuse ];
+
+  meta = {
+    description = "FUSE AFP implementation";
+    homepage = "https://sites.google.com/site/alexthepuffin/home";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d522071f343b..e402a3d9541c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -470,6 +470,8 @@ let
 
   afl = callPackage ../tools/security/afl { };
 
+  "afpfs-fuse" = callPackage ../tools/filesystems/afpfs-fuse { };
+
   ahcpd = callPackage ../tools/networking/ahcpd { };
 
   aide = callPackage ../tools/security/aide { };
