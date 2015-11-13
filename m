From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_elisp-ffi:_git-20141103_=E2=86=92_1.0.0?=
Date: Fri, 13 Nov 2015 23:11:33 +0000
Message-ID: <11015.patch.195246c316b1@nixpkgs.nixlore.dev>
In-Reply-To: <11015@nixpkgs.nixlore.dev>
References: <11015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11015/commits/195246c316b186473192a5704ed0c3c178c72767
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 1a8812dde78f..6765c6208c81 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -100,13 +100,13 @@ let self = _self // overrides;
   };
 
   elisp-ffi = melpaBuild rec {
-    pname = "elisp-ffi-git";
-    version = "20141103";
+    pname = "elisp-ffi";
+    version = "1.0.0";
     src = fetchFromGitHub {
         owner = "skeeto";
         repo = "elisp-ffi";
-        rev = "eb3d826d68ace9f9a41515ab3820376c0d141634";
-        sha256 = "0w7r56qf2h8wgfs81fc9k8w8949kf2djyhsh8p12dk365nm11n2s";
+        rev = "${version}";
+        sha256 = "0z2n3h5l5fj8wl8i1ilfzv11l3zba14sgph6gz7dx7q12cnp9j22";
     };
     buildInputs = [ external.libffi ];
     preBuild = "make";
