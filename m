From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Tue, 15 Dec 2026 13:06:00 +0000
Message-ID: <602766.patch.1c20a24cc39f@nixpkgs.nixlore.dev>
In-Reply-To: <602766@nixpkgs.nixlore.dev>
References: <602766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602766/commits/1c20a24cc39f19c20ffa5d4e5be89a85d563b720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215130600.zUosXDyoYOwKjmLLmKOWlVoXyqJ5lB_Zm0L1AxCFO8Q@z>

(cherry picked from commit 7d7c9cb742462060baaddfb42029941078b6e043)
---
 pkgs/by-name/sy/syncthingtray/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 9bf55d64d439..64f9eb47ba45 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   kdePackages,
   cpp-utilities,
   boost,
   cmake,
   iconv,
   cppunit,
+  perl,
   syncthing,
   xdg-utils,
   webviewSupport ? true,
@@ -28,24 +28,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.1.7";
+  version = "2.1.10";
   pname = "syncthingtray";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "syncthingtray";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7yKK27EIzCwuKMPUmv9ekVSrexvKgFQOA3LlrP/9+w4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B+3d16gstznmogsnw4LLuRE/XkpD12u3Te+LQEhU1tg=";
   };
 
-  patches = [
-    # https://github.com/Martchus/syncthingtray/issues/463
-    (fetchpatch {
-      url = "https://github.com/Martchus/syncthingtray/commit/cf2aa323f935041a55a8852a19a63968c832f517.patch";
-      hash = "sha256-nE7+RB0Wk6NirljqaCSNPXBxmAvPLMBOzyT+Rl7OkBw=";
-    })
-  ];
-
   buildInputs = [
     kdePackages.qtbase
     kdePackages.qtsvg
@@ -68,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.wrapQtAppsHook
     cmake
     kdePackages.qttools
+    perl
     syncthing # Server started by the tests
   ]
   ++ lib.optionals plasmoidSupport [ kdePackages.extra-cmake-modules ];
