From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] next-gtk-webkit: init at 1.5.0
Date: Fri, 17 Apr 2020 21:43:09 +0000
Message-ID: <85465.patch.0dbd712deae8@nixpkgs.nixlore.dev>
In-Reply-To: <85465@nixpkgs.nixlore.dev>
References: <85465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85465/commits/0dbd712deae82c691b1782138f67cc65e32b4072
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/next/default.nix            | 13 ++++---------
 pkgs/top-level/all-packages.nix                     |  1 +
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/next/default.nix b/pkgs/applications/networking/browsers/next/default.nix
index e03f918a587c..0d92206bf58d 100644
--- a/pkgs/applications/networking/browsers/next/default.nix
+++ b/pkgs/applications/networking/browsers/next/default.nix
@@ -2,16 +2,11 @@
 , fetchFromGitHub
 , lispPackages
 , sbcl
-, callPackage
-}:
-
-let
 
-  # This is the wrapped webkitgtk platform port that we hardcode into the Lisp Core.
-  # See https://github.com/atlas-engineer/next/tree/master/ports#next-platform-ports
-  next-gtk-webkit = callPackage ./next-gtk-webkit.nix {};
-
-in
+# This is the wrapped webkitgtk platform port that we hardcode into the Lisp Core.
+# See https://github.com/atlas-engineer/next/tree/master/ports#next-platform-ports
+, next-gtk-webkit
+}:
 
 stdenv.mkDerivation rec {
   pname = "next";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7b711d5277c..96c0b86cf14b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4753,6 +4753,7 @@ in
   netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
 
   next = callPackage ../applications/networking/browsers/next { };
+  next-gtk-webkit = callPackage ../applications/networking/browsers/next/next-gtk-webkit.nix { };
 
   nfpm = callPackage ../tools/package-management/nfpm { };
 
