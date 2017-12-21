From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] kgocode-kde4: drop
Date: Thu, 21 Dec 2017 08:56:11 +0000
Message-ID: <32927.patch.c70ba3d5115e@nixpkgs.nixlore.dev>
In-Reply-To: <32927@nixpkgs.nixlore.dev>
References: <32927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32927/commits/c70ba3d5115e0ba967057151f8b45ccbe09f015b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kgocode/default.nix | 26 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/applications/misc/kgocode/default.nix

diff --git a/pkgs/applications/misc/kgocode/default.nix b/pkgs/applications/misc/kgocode/default.nix
deleted file mode 100644
index b12c9fe25510..000000000000
--- a/pkgs/applications/misc/kgocode/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ fetchgit, stdenv, cmake, kdelibs4, automoc4 } :
-
-stdenv.mkDerivation rec {
-  name = "kgocode-0.0.1";
-
-  buildInputs = [ cmake kdelibs4 automoc4 ];
-
-  src = fetchgit {
-    url = https://bitbucket.org/lucashnegri/kgocode.git;
-    rev = "024536e4b2f371db4f51c1d80fb6b444352ff6a6";
-    sha256 = "10q4nvx3wz5wl3wwpfprz26j4x59s41bpdgafbg6604im58hklal";
-  };
-
-  meta = with stdenv.lib; {
-    description = "Go code completion for Kate, KDevelop and others";
-    longDescription = ''
-      A plugin for KTextEditor (Kate, KDevelop, among others) that provides
-      basic code completion for the Go programming language.
-      Uses gocode as completion provider.
-    '';
-    homepage    = https://bitbucket.org/lucashnegri/kgocode/overview;
-    maintainers = with maintainers; [ qknight ];
-    license = licenses.gpl3Plus;
-    platforms   = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb991b448aea..675c80cc2775 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13033,8 +13033,6 @@ with pkgs;
 
   gocode = callPackage ../development/tools/gocode { };
 
-  kgocode = callPackage ../applications/misc/kgocode { };
-
   gotags = callPackage ../development/tools/gotags { };
 
   golint = callPackage ../development/tools/golint { };
