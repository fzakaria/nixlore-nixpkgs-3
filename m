From: "ajevans" <github@agileand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crashplan: refactor allowing local version bumping with overrideAttrs
Date: Sat, 17 Jun 2017 11:40:40 +0000
Message-ID: <26666.patch.e77910f29641@nixpkgs.nixlore.dev>
In-Reply-To: <26666@nixpkgs.nixlore.dev>
References: <26666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26666/commits/e77910f29641c4f222d5a5092c9b5c725dea69c1
X-GitHub-Login: forficate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not possible to increment the version of crashplan locally using overrideAttrs due to the hardcoded version in the installPhase.

Now a user can modify the `src` and `name` values to increment the version manually in there configuration using overrideAttrs.
---
 pkgs/applications/backup/crashplan/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index b5b4b23353a0..383b90c2c58c 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -7,13 +7,11 @@ let
 in stdenv.mkDerivation rec {
   name = "crashplan-${version}-r${rev}";
 
-  crashPlanArchive = fetchurl {
+  src = fetchurl {
     url = "https://download.code42.com/installs/linux/install/CrashPlan/CrashPlan_${version}_Linux.tgz";
     sha256 = "0wh8lcm06ilcyncnp4ckg4yhyf9z3gb6v1kr111j4bpgmnd0v1yf";
   };
 
-  srcs = [ crashPlanArchive ];
-
   meta = with stdenv.lib; {
     description = "An online/offline backup solution";
     homepage = "http://www.crashplan.org";
@@ -31,7 +29,7 @@ in stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir $out
-    zcat -v CrashPlan_${version}.cpi | (cd $out; cpio -i -d -v --no-preserve-owner)
+    zcat -v CrashPlan_*.cpi | (cd $out; cpio -i -d -v --no-preserve-owner)
 
     # sed -i "s|<manifestPath>manifest</manifestPath>|<manifestPath>${manifestdir}</manifestPath>|g" $out/conf/default.service.xml
 
