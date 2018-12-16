From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 16 Dec 2018 22:59:14 +0000
Message-ID: <52409.patch.9e293b3bdb8f@nixpkgs.nixlore.dev>
In-Reply-To: <52409@nixpkgs.nixlore.dev>
References: <52409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52409/commits/9e293b3bdb8f767ce41db74e285c240571f61c37
X-GitHub-Login: ffinkdevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: ffinkdevs <fink@h0st.space>
---
 pkgs/tools/backup/duplicacy/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/duplicacy/default.nix b/pkgs/tools/backup/duplicacy/default.nix
index b7b1541761c4..d217864e93e6 100644
--- a/pkgs/tools/backup/duplicacy/default.nix
+++ b/pkgs/tools/backup/duplicacy/default.nix
@@ -1,7 +1,7 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "duplicacy-${version}";
+  pname = "duplicacy";
   version = "2.1.2";
 
   goPackagePath = "github.com/gilbertchen/duplicacy/";
@@ -19,8 +19,7 @@ buildGoPackage rec {
   '';
 
   installPhase = ''
-    mkdir -p $bin/bin
-    cp duplicacy_main $bin/bin/duplicacy
+    install -D duplicacy_main $bin/bin/duplicacy
   '';
 
   meta = with lib; {
