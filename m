From: "Averell Dalton" <averell+nixpkgs@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] nextcloud-client: fix crash
Date: Thu, 14 Mar 2019 21:25:17 +0000
Message-ID: <57667.patch.c4cf19fe20b9@nixpkgs.nixlore.dev>
In-Reply-To: <57667@nixpkgs.nixlore.dev>
References: <57667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57667/commits/c4cf19fe20b9f01580af704d00be54dfa68091e6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfc7cdac452170ee07363d2a707d36dcb4441083)
Signed-off-by: Maximilian Bosch <maximilian@mbosch.me>
---
 .../networking/nextcloud-client/default.nix           | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index 4eaf2fa2b911..666da1fef8bc 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchgit, cmake, pkgconfig, qtbase, qtwebkit, qtkeychain, qttools, sqlite
-, inotify-tools, makeWrapper, libgnome-keyring, openssl_1_1_0, pcre, qtwebengine
+, inotify-tools, makeWrapper, libgnome-keyring, openssl_1_1_0, pcre, qtwebengine, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -13,6 +13,15 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  # Patches contained in next (>2.5.1) release
+  patches = [
+    (fetchpatch {
+      name = "fix-qtwebengine-crash";
+      url = "https://patch-diff.githubusercontent.com/raw/nextcloud/desktop/pull/959.patch";
+      sha256 = "00qx976az2rb1gwl1rxapm8gqj42yzqp8k2fasn3h7b30lnxdyr0";
+    })
+  ];
+
   nativeBuildInputs = [ pkgconfig cmake makeWrapper ];
 
   buildInputs = [ qtbase qtwebkit qtkeychain qttools qtwebengine sqlite openssl_1_1_0.out pcre inotify-tools ];
