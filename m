From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vim-cpsm: fix build
Date: Sat, 30 Dec 2017 14:57:29 +0000
Message-ID: <33203.patch.31d01e3bb0ce@nixpkgs.nixlore.dev>
In-Reply-To: <33203@nixpkgs.nixlore.dev>
References: <33203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33203/commits/31d01e3bb0cef3742ddebd82715192465cf8afa7
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix                  | 14 ++++----------
 .../vim-plugins/vim2nix/additional-nix-code/cpsm   | 14 ++++----------
 2 files changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 05bcf62beec6..515a39f947eb 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -1341,17 +1341,11 @@ rec {
       sha256 = "0x5jac7x85bqdh38vggi1fvxjw2z29b2227n471f3cxy8arvylrw";
     };
     dependencies = [];
-    buildInputs = [
-      python3
-      stdenv
-      cmake
-      boost
-      icu
-    ];
-    buildPhase = ''
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ boost icu python3 ];
+    cmakeFlags = [ "-DPY3:BOOL=ON" ];
+    preConfigure = ''
       patchShebangs .
-      export PY3=ON
-      ./install.sh
     '';
   };
 
diff --git a/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/cpsm b/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/cpsm
index ea360765925b..6b75496fe568 100644
--- a/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/cpsm
+++ b/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/cpsm
@@ -1,12 +1,6 @@
-    buildInputs = [
-      python3
-      stdenv
-      cmake
-      boost
-      icu
-    ];
-    buildPhase = ''
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ boost icu python3 ];
+    cmakeFlags = [ "-DPY3:BOOL=ON" ];
+    preConfigure = ''
       patchShebangs .
-      export PY3=ON
-      ./install.sh
     '';
