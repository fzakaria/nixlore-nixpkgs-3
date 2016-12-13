From: "Matthew Daiter" <matthew@nomoko.camera>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv3: pull patches only if necessary
Date: Tue, 13 Dec 2016 11:05:51 +0000
Message-ID: <21116.patch.d6f1081314e0@nixpkgs.nixlore.dev>
In-Reply-To: <21116@nixpkgs.nixlore.dev>
References: <21116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21116/commits/d6f1081314e0ea341bd237e9064e94a1b5ce874a
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/3.x.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index d86a2671cded..388167319c12 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -42,16 +42,17 @@ stdenv.mkDerivation rec {
     sha256 = "1l0w12czavgs0wzw1c594g358ilvfg2fn32cn8z7pv84zxj4g429";
   };
 
-  patches = [
-    (fetchpatch { # Patch for CUDA 8 compatibility
-      url = "https://github.com/opencv/opencv/commit/10896129b39655e19e4e7c529153cb5c2191a1db.patch";
-      sha256 = "0jka3kxxywgs3prqqgym5kav6p73rrblwj50k1nf3fvfpk194ah1";
-    })
-    (fetchpatch { # Patch to add CUDA Compute Capability compilation targets up to 6.0
-      url = "https://github.com/opencv/opencv/commit/d76f258aebdf63f979a205cabe6d3e81700a7cd8.patch";
-      sha256 = "00b3msfgrcw7laij6qafn4b18c1dl96xxpzwx05wxzrjldqb6kqg";
-    })
-  ];
+  patches =
+    lib.optionals enableCuda [
+      (fetchpatch { # Patch for CUDA 8 compatibility
+        url = "https://github.com/opencv/opencv/commit/10896129b39655e19e4e7c529153cb5c2191a1db.patch";
+        sha256 = "0jka3kxxywgs3prqqgym5kav6p73rrblwj50k1nf3fvfpk194ah1";
+      })
+      (fetchpatch { # Patch to add CUDA Compute Capability compilation targets up to 6.0
+        url = "https://github.com/opencv/opencv/commit/d76f258aebdf63f979a205cabe6d3e81700a7cd8.patch";
+        sha256 = "00b3msfgrcw7laij6qafn4b18c1dl96xxpzwx05wxzrjldqb6kqg";
+      })
+    ];
 
   preConfigure =
     let ippicvVersion = "20151201";
