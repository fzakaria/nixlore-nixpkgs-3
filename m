From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] curl 7.15: Disable on Darwin
Date: Thu, 14 May 2015 20:01:54 +0000
Message-ID: <7845.patch.4c76dda4dd6d@nixpkgs.nixlore.dev>
In-Reply-To: <7845@nixpkgs.nixlore.dev>
References: <7845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7845/commits/4c76dda4dd6d9e85504d24bde076c24ed678a2a0
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing and this version of curl is not used for anything
useful on Darwin, so it's not worth fixing.
---
 pkgs/tools/networking/curl/7.15.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/7.15.nix b/pkgs/tools/networking/curl/7.15.nix
index 2b13437d95ca..4e533878ec18 100644
--- a/pkgs/tools/networking/curl/7.15.nix
+++ b/pkgs/tools/networking/curl/7.15.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://curl.haxx.se/";
     description = "A command line tool for transferring files with URL syntax";
-    platforms = stdenv.lib.platforms.all;
+    platforms = with stdenv.lib.platforms; allBut darwin;
   };
 }
