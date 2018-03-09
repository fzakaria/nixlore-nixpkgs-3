From: "Massimo Siboldi" <mdsiboldi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: 1.6.5 -> 1.6.6
Date: Fri, 09 Mar 2018 02:56:42 +0000
Message-ID: <36596.patch.8d83fbc1420d@nixpkgs.nixlore.dev>
In-Reply-To: <36596@nixpkgs.nixlore.dev>
References: <36596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36596/commits/8d83fbc1420d61a00a21ef0cfb6fc7e2f8fdb5f1
X-GitHub-Login: mdsib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of znc fixes `--makepem` segfault.
---
 nixos/modules/services/networking/znc.nix    | 2 +-
 pkgs/applications/networking/znc/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
index 72313ab2ee14..e0ec7fb1cb3f 100644
--- a/nixos/modules/services/networking/znc.nix
+++ b/nixos/modules/services/networking/znc.nix
@@ -28,7 +28,7 @@ let
   # Keep znc.conf in nix store, then symlink or copy into `dataDir`, depending on `mutable`.
   notNull = a: ! isNull a;
   mkZncConf = confOpts: ''
-    Version = 1.6.3
+    Version = ${pkgs.znc.version}
     ${concatMapStrings (n: "LoadModule = ${n}\n") confOpts.modules}
 
     <Listener l>
diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 88d1ae7fae13..5552273d7fee 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -9,11 +9,11 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "znc-${version}";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchurl {
     url = "http://znc.in/releases/archive/${name}.tar.gz";
-    sha256 = "1jia6kq6bp8yxfj02d5vj9vqb4pylqcldspyjj6iz82kkka2a0ig";
+    sha256 = "7fb841bc71dc1749b1dc081e9eaf22ceb56ebb03c6b1d8804a4f9eb8bbd59525";
   };
 
   nativeBuildInputs = [ pkgconfig ];
