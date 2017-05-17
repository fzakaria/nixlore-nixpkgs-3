From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Revert "pthread-stubs: init at 0.4"
Date: Wed, 17 May 2017 10:11:42 +0000
Message-ID: <25852.patch.ff647bab8b89@nixpkgs.nixlore.dev>
In-Reply-To: <25852@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852/commits/ff647bab8b89e3e3ad8f5c5e51f2ba03d2ab5aca
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3b0d9b6868d50da7d106dbf71d3491095125cb91.
---
 .../libraries/pthread-stubs/default.nix         | 17 -----------------
 pkgs/top-level/all-packages.nix                 |  2 --
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/development/libraries/pthread-stubs/default.nix

diff --git a/pkgs/development/libraries/pthread-stubs/default.nix b/pkgs/development/libraries/pthread-stubs/default.nix
deleted file mode 100644
index 6891c7f04694..000000000000
--- a/pkgs/development/libraries/pthread-stubs/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  name = "pthread-stubs-${version}";
-  version = "0.4";
-
-  src = fetchurl {
-    url = "https://xcb.freedesktop.org/dist/libpthread-stubs-${version}.tar.gz";
-    sha256 = "1ng9f30hqhn6fmp6n56lrymk81m4wlpv1mybifhcx701g5mnimah";
-  };
-
-  meta = with stdenv.lib; {
-    description = "pthread stubs not provided by native libc";
-    homepage = "https://xcb.freedesktop.org";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10b3f7a23589..48a251d71e2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3681,8 +3681,6 @@ with pkgs;
 
   psutils = callPackage ../tools/typesetting/psutils { };
 
-  pthread_stubs = callPackage ../development/libraries/pthread-stubs { };
-
   pv = callPackage ../tools/misc/pv { };
 
   pwgen = callPackage ../tools/security/pwgen { };
