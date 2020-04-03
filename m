From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] peertube: Remove LDAP support patches
Date: Fri, 03 Apr 2020 13:52:31 +0000
Message-ID: <84189.patch.8db02d05ddbe@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/8db02d05ddbe619b8124cf61895359c414a0f5e1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/peertube/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 8d09df8e7ce3..8beb052b33e8 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -8,8 +8,6 @@
 , python
 , nodejs
 , nodePackages
-
-, ldap ? false
 }:
 
 let
@@ -37,7 +35,7 @@ let
   };
 
   patchedPackages = stdenv.mkDerivation (fetchedGithub ./peertube.json // rec {
-    patches = if ldap then [ ./ldap.patch ././yarn_fix_bluebird_ldap.patch ] else [ ./yarn_fix_bluebird.patch ];
+    patches = [ ./yarn_fix_bluebird.patch ];
     installPhase = ''
       mkdir $out
       cp package.json yarn.lock $out/
@@ -133,7 +131,7 @@ let
   );
 
   patchedServer = stdenv.mkDerivation (fetchedGithub ./peertube.json // rec {
-    patches = lib.optionals ldap [ ./ldap.patch ] ++ [ ./sendmail.patch ];
+    patches = [ ./sendmail.patch ];
 
     buildPhase = ''
       ln -s ${yarnModules}/node_modules .
@@ -158,8 +156,6 @@ stdenv.mkDerivation rec {
     sha256 = "18fp3fy1crw67gdpc29nr38b5zy2f68l70w47zwp7dzhd8bbbipp";
   };
 
-  patches = lib.optionals ldap [ ./ldap_yarn.patch ];
-
   buildPhase = ''
     ln -s ${yarnModulesProd}/node_modules .
     rm -rf dist/server && cp -a ${patchedServer}/server dist
