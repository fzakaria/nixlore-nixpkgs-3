From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valauncher: remove
Date: Fri, 16 Nov 2018 00:37:23 +0000
Message-ID: <50438.patch.56a053312846@nixpkgs.nixlore.dev>
In-Reply-To: <50438@nixpkgs.nixlore.dev>
References: <50438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50438/commits/56a0533128461b8c7acdac7fe71564dbcd992531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use/maintain this software.
see: https://github.com/Mic92/valauncher
---
 pkgs/applications/misc/valauncher/default.nix | 28 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/applications/misc/valauncher/default.nix

diff --git a/pkgs/applications/misc/valauncher/default.nix b/pkgs/applications/misc/valauncher/default.nix
deleted file mode 100644
index 38c4055a10bb..000000000000
--- a/pkgs/applications/misc/valauncher/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, gtk3, vala, pkgconfig, gnome3, gobjectIntrospection }:
-
-stdenv.mkDerivation rec {
-  version = "1.3.1";
-  name = "valauncher-${version}";
-
-  src = fetchFromGitHub {
-    owner = "Mic92";
-    repo = "valauncher";
-    rev = "v${version}";
-    sha256 = "18969v870737jg1q0l3d05pb9mxsrcpdi0mnyz94rwkspszvxxqi";
-  };
-
-  nativeBuildInputs = [
-    cmake vala pkgconfig
-    # For setup hook
-    gobjectIntrospection
-  ];
-  buildInputs = [ gtk3 gnome3.libgee ];
-
-  meta = with stdenv.lib; {
-      description = "A fast dmenu-like gtk3 application launcher";
-      homepage = https://github.com/Mic92/valauncher;
-      license = licenses.mit;
-      maintainers = with maintainers; [ mic92 ];
-      platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a3368e686e6..be30a885759a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22636,8 +22636,6 @@ with pkgs;
 
   unixcw = callPackage ../applications/misc/unixcw { };
 
-  valauncher = callPackage ../applications/misc/valauncher { };
-
   vault = callPackage ../tools/security/vault { };
 
   vaultenv = haskellPackages.vaultenv;
