From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] testdisk: inline platform specific option defaults
Date: Sun, 29 Sep 2019 01:44:20 +0000
Message-ID: <69945.patch.b2b29d4398fd@nixpkgs.nixlore.dev>
In-Reply-To: <69945@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945/commits/b2b29d4398fd048b25ca206d5e45272e871c7ebe
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to read since one does not need to be aware
of overrides in all-packages.nix.
---
 pkgs/tools/system/testdisk/default.nix | 5 ++---
 pkgs/top-level/all-packages.nix        | 5 +----
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
index 52cb3c4cee14..c157c4a355fd 100644
--- a/pkgs/tools/system/testdisk/default.nix
+++ b/pkgs/tools/system/testdisk/default.nix
@@ -7,8 +7,8 @@
 , libjpeg
 , zlib
 , libewf
-, enableNtfs ? false, ntfs3g ? null
-, enableExtFs ? false, e2fsprogs ? null
+, enableNtfs ? stdenv.isDarwin, ntfs3g ? null
+, enableExtFs ? stdenv.isDarwin, e2fsprogs ? null
 , enableQt ? false, qtbase ? null, qttools ? null, qwt ? null
 }:
 
@@ -65,4 +65,3 @@ assert enableQt -> qwt != null;
     maintainers = with maintainers; [ fgaz eelco ];
   };
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c65bbc032046..5c6fae4ed5a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6834,10 +6834,7 @@ in
 
   xe = callPackage ../tools/system/xe { };
 
-  testdisk = libsForQt5.callPackage ../tools/system/testdisk {
-    enableExtFs = !stdenv.isDarwin;
-    enableNtfs = !stdenv.isDarwin;
-  };
+  testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
 
   testdisk-qt = testdisk.override { enableQt = true; };
 
