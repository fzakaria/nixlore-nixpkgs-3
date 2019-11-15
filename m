From: "thefenriswolf" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update default.nix
Date: Fri, 15 Nov 2019 11:21:03 +0000
Message-ID: <73452.patch.5140e78c0f1a@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/5140e78c0f1ab2f2497bcf3cd4f20d387ad6281c
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tensorman/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
index c6c47618ec6f..4c13a6b7a04a 100644
--- a/pkgs/tools/misc/tensorman/default.nix
+++ b/pkgs/tools/misc/tensorman/default.nix
@@ -1,7 +1,7 @@
 #{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchzip }:
 
 rustPlatform.buildRustPackage rec {
-  name = "tensorman-${version}";
+  pname = "tensorman-${version}";
   version = "0.1.0";
 
  src = fetchzip{
@@ -18,9 +18,9 @@ cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";
 
   meta = with stdenv.lib; {
     description = "Utility for easy management of Tensorflow containers";
-    homepage = https://github.com/pop-os/tensorman/;
+    homepage = "https://github.com/pop-os/tensorman/";
     license = stdenv.lib.licenses.gpl3;
     platforms =  [ "x86_64-linux" ];
-    maintainers = [  ];
+    maintainers = [ "thefenriswolf" ];
   };
 }
