From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] emacs-package: remove emacs-packages-gen
Date: Fri, 17 Apr 2015 17:39:10 +0000
Message-ID: <7431.patch.e684e2895682@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/e684e28956824b54786900fb71f84121e6e733db
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e35fa26bee3..98da11a59fb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10303,8 +10303,16 @@ let
   elvis = callPackage ../applications/editors/elvis { };
 
   emacs = emacs24;
-  emacs-packages = emacs24-packages;
-  emacs-packages-unstable = emacs24-packages-unstable;
+
+  emacs-packages = recurseIntoAttrs (callPackage ./emacs-packages.nix {
+    inherit emacs;
+    path = ./emacs-packages.json;
+  });
+
+  emacs-packages-unstable = recurseIntoAttrs (callPackage ./emacs-packages.nix {
+    inherit emacs;
+    path = ./emacs-packages-unstable.json;
+  });
 
   emacs24 = callPackage ../applications/editors/emacs-24 {
     # use override to enable additional features
@@ -10315,6 +10323,9 @@ let
     imagemagick = null;
   };
 
+  emacs24-packages = emacs-packages.override { emacs = emacs24; };
+  emacs24-packages-unstable = emacs-packages-unstable.override { emacs = emacs24; };
+
   emacs24-nox = lowPrio (appendToName "nox" (emacs24.override {
     withX = false;
   }));
@@ -10330,20 +10341,6 @@ let
   });
   emacs24Macport = self.emacs24Macport_24_5;
 
-  emacs-packages-gen = emacs: callPackage ./emacs-packages.nix {
-    inherit emacs;
-    path = ./emacs-packages.json;
-  };
-
-  emacs-packages-unstable-gen = emacs: callPackage ./emacs-packages.nix {
-    inherit emacs;
-    path = ./emacs-packages-unstable.json;
-  };
-
-  emacs24-packages = recurseIntoAttrs (emacs-packages-gen emacs24);
-
-  emacs24-packages-unstable = recurseIntoAttrs (emacs-packages-unstable-gen emacs24);
-
   inherit (gnome3) empathy;
 
   enhanced-ctorrent = callPackage ../applications/networking/enhanced-ctorrent { };
