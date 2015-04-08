From: "Artyom Shalkhakov" <artyom.shalkhakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Emacs MELPA packages: e2wm and window-layout.
Date: Wed, 08 Apr 2015 14:54:05 +0000
Message-ID: <7268.patch.7ee8d95ff215@nixpkgs.nixlore.dev>
In-Reply-To: <7268@nixpkgs.nixlore.dev>
References: <7268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7268/commits/7ee8d95ff215f8baabafa401d06097ca8a8fb765
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-melpa-packages.nix | 27 ++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-melpa-packages.nix b/pkgs/top-level/emacs-melpa-packages.nix
index e8f965a784a4..b7dff65f2c3f 100644
--- a/pkgs/top-level/emacs-melpa-packages.nix
+++ b/pkgs/top-level/emacs-melpa-packages.nix
@@ -13,7 +13,7 @@
 #       package-user-dir "~/.nix-profile/share/emacs/site-lisp/elpa")
 # (package-initialize)
 
-with stdenv.lib.licences;
+with stdenv.lib.licenses;
 
 let
   melpaBuild = import ../build-support/melpa {
@@ -727,4 +727,29 @@ rec {
     };
     meta = { licence = gpl3Plus; };
   };
+
+  window-layout = melpaBuild rec {
+    pname   = "window-layout";
+    version = "1.2";
+    src = fetchFromGitHub {
+      owner  = "kiwanami";
+      repo   = "emacs-window-layout";
+      rev    = "d302b9c71ae9e2e26b0c234942eac0fed4ca6394";
+      sha256 = "11acn1wja9b0rbz705s78qlb3hsw0xy134c5r70bidpvh10dl1s6";
+    };
+    meta = { licence = gpl3Plus; };
+  };
+
+  e2wm = melpaBuild rec {
+    pname = "e2wm";
+    version = "1.2";
+    src = fetchFromGitHub {
+      owner  = "kiwanami";
+      repo   = "emacs-window-manager";
+      rev    = "531476ca3549454073ad86932ddcb040b38543dd";
+      sha256 = "1mijpq992gpky42v19mxanaib625rksazfs94m0inx9pd5pggics";
+    };
+    packageRequires = [ window-layout ];
+    meta = { licence = gpl3Plus; };
+  };
 }
