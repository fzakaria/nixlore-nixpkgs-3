From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2_proxy: Backport security fix (CVE-2017-1000070)
Date: Mon, 27 Apr 2020 08:15:50 +0000
Message-ID: <86108.patch.92ab8778e888@nixpkgs.nixlore.dev>
In-Reply-To: <86108@nixpkgs.nixlore.dev>
References: <86108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86108/commits/92ab8778e888b4a5ef589ec152f92b517a786297
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 20.03 still uses old oauth2_proxy (3.2.0), which is not compatible
with the newest one (5.1.0), this change backports an important security
fix to 3.2.0:

https://github.com/oauth2-proxy/oauth2-proxy/commit/a316f8a06f3c0ca2b5fc5fa18a91781b313607b2

The vulnerability is an open redirect, where a bad actor can redirect a
session to another domain using `/\` in redirect URIs.
---
 pkgs/servers/oauth2_proxy/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
index d094fda84b4f..2c941638dd41 100644
--- a/pkgs/servers/oauth2_proxy/default.nix
+++ b/pkgs/servers/oauth2_proxy/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoPackage, fetchFromGitHub, fetchpatch }:
 
 buildGoPackage rec {
   pname = "oauth2_proxy";
@@ -15,6 +15,14 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
+  patches = [ 
+    (fetchpatch {
+        url = https://github.com/oauth2-proxy/oauth2-proxy/commit/a316f8a06f3c0ca2b5fc5fa18a91781b313607b2.patch;
+        excludes = [ "CHANGELOG.md" ];
+        sha256 = "1bnij902418hy1rh9d1g16wpxw5w6zvg52iylbs2y1zi88y7a01c";
+    })
+  ];
+
   meta = with lib; {
     description = "A reverse proxy that provides authentication with Google, Github or other provider";
     homepage = https://github.com/pusher/oauth2_proxy/;
