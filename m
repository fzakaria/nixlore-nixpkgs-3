From: =?utf-8?q?Jos=C3=A9-Paul_Dominguez?= <jose-paul.dominguez@algolia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxychains-ng: refactor
Date: Thu, 29 Aug 2019 13:32:40 +0000
Message-ID: <67688.patch.07eddf45ac00@nixpkgs.nixlore.dev>
In-Reply-To: <67688@nixpkgs.nixlore.dev>
References: <67688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67688/commits/07eddf45ac005d48130798827b2c33fc551c16e9
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply PR remarks.
---
 pkgs/tools/networking/proxychains-ng/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
index 08e02bd4003a..be11492d5d03 100644
--- a/pkgs/tools/networking/proxychains-ng/default.nix
+++ b/pkgs/tools/networking/proxychains-ng/default.nix
@@ -1,25 +1,22 @@
 { stdenv, fetchFromGitHub }:
 
-let
-  proxychains-ng-src-4-14 = fetchFromGitHub {
+stdenv.mkDerivation {
+  pname = "proxychains-ng";
+  version = "4.14";
+
+  src = fetchFromGitHub {
     owner = "rofl0r";
     repo = "proxychains-ng";
     rev = "e895fb713ac1c1e92ee0795645f220573181c6fb";
     sha256 = "03wk2xpxwc7kwlq6z9jf9df1vlh6p0dn0kf826fh1k7nfaa8c4py";
   };
-in
-stdenv.mkDerivation rec {
-  name = "proxychains-ng-${version}";
-  version = "4.14";
-
-  src = proxychains-ng-src-4-14;
   doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = https://github.com/rofl0r/proxychains-ng;
     changelog = "https://github.com/rofl0r/proxychains-ng/tree/v${version}";
     license = licenses.gpl2;
-    platforms = with platforms; linux ++ freebsd ++ netbsd ++ openbsd ++ darwin;
+    platforms = platforms.unix;
     description = "Proxifier";
   };
 }
