From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pakcs: 2.0.2-b9 -> 2.0.2
Date: Sat, 17 Nov 2018 02:06:11 +0000
Message-ID: <50487.patch.7142a3a8ec3a@nixpkgs.nixlore.dev>
In-Reply-To: <50487@nixpkgs.nixlore.dev>
References: <50487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50487/commits/7142a3a8ec3a978edfa47c7a1099456d6260575d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/pakcs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
index 412864cd1600..ef53280b679c 100644
--- a/pkgs/development/compilers/pakcs/default.nix
+++ b/pkgs/development/compilers/pakcs/default.nix
@@ -6,9 +6,11 @@
 let
   name = "pakcs-2.0.2";
 
+  # Don't switch to development release without a reason, because its
+  # source updates without version bump. Prefer current release instead.
   src = fetchurl {
     url = "https://www.informatik.uni-kiel.de/~pakcs/download/${name}-src.tar.gz";
-    sha256 = "086nbsfv363cwrfxzhs54ggdwwkh1ms0pn0v1a4lvqlksjm7jdhv";
+    sha256 = "1hm80gvpsifbsfi13i0iiv7f2b72ymw98bbrm6a8hjsbnfw55jvg";
   };
 
   curry-frontend = (haskellPackages.override {
