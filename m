From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Android had 2 androidsdk_4_4 definitions, fix
Date: Sun, 24 Aug 2014 09:36:44 +0000
Message-ID: <3752.patch.1924585fe819@nixpkgs.nixlore.dev>
In-Reply-To: <3752@nixpkgs.nixlore.dev>
References: <3752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3752/commits/1924585fe8194d980f7221310aca3b151acd997f
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appeared after a rebase over master
---
 pkgs/development/mobile/androidenv/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 612463ee6853..1678cbbb93fb 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -98,12 +98,6 @@ rec {
     useGoogleAPIs = true;
   };
 
-  androidsdk_4_4 = androidsdk {
-    platformVersions = [ "19" ];
-    abiVersions = [ "armeabi-v7a" "x86" ];
-    useGoogleAPIs = true;
-  };
-
   androidndk = import ./androidndk.nix {
     inherit (pkgs) stdenv fetchurl lib zlib ncurses makeWrapper;
     inherit (pkgs) coreutils file findutils gawk gnugrep gnused jdk which;
