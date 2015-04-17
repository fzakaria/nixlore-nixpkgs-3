From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] add emacs-packages-unstable
Date: Fri, 17 Apr 2015 17:39:06 +0000
Message-ID: <7431.patch.acdb8ae32791@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/acdb8ae327916460e3172a2b95844ce2a78073ec
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d51b946fad..4e35fa26bee3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10304,6 +10304,7 @@ let
 
   emacs = emacs24;
   emacs-packages = emacs24-packages;
+  emacs-packages-unstable = emacs24-packages-unstable;
 
   emacs24 = callPackage ../applications/editors/emacs-24 {
     # use override to enable additional features
@@ -10334,8 +10335,15 @@ let
     path = ./emacs-packages.json;
   };
 
+  emacs-packages-unstable-gen = emacs: callPackage ./emacs-packages.nix {
+    inherit emacs;
+    path = ./emacs-packages-unstable.json;
+  };
+
   emacs24-packages = recurseIntoAttrs (emacs-packages-gen emacs24);
 
+  emacs24-packages-unstable = recurseIntoAttrs (emacs-packages-unstable-gen emacs24);
+
   inherit (gnome3) empathy;
 
   enhanced-ctorrent = callPackage ../applications/networking/enhanced-ctorrent { };
