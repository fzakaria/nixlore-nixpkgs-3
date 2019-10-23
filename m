From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libressl_2_8: remove, not maintained anymore
Date: Wed, 23 Oct 2019 17:11:12 +0000
Message-ID: <71835.patch.671a1182e3ee@nixpkgs.nixlore.dev>
In-Reply-To: <71835@nixpkgs.nixlore.dev>
References: <71835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71835/commits/671a1182e3ee411a6588ce95410f7d7a1f23d1cc
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable LibreSSL releases are supported one year after their OpenBSD release.
OpenBSD 6.4 with this branch was released on 2018-10-18.
---
 pkgs/development/libraries/libressl/default.nix | 5 -----
 pkgs/top-level/all-packages.nix                 | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 84e97c4f6de8..285d7b607e7b 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -64,11 +64,6 @@ let
 
 in {
 
-  libressl_2_8 = generic {
-    version = "2.8.3";
-    sha256 = "0xw4z4z6m7lyf1r4m2w2w1k7as791c04ygnfk4d7d0ki0h9hnr4v";
-  };
-
   libressl_2_9 = generic {
     version = "2.9.2";
     sha256 = "1m6mz515dcbrbnyz8hrpdfjzdmj1c15vbgnqxdxb89g3z9kq3iy4";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52b74482f166..845218461b2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13099,7 +13099,6 @@ in
   openvdb = callPackage ../development/libraries/openvdb {};
 
   inherit (callPackages ../development/libraries/libressl { })
-    libressl_2_8
     libressl_2_9
     libressl_3_0;
 
