From: "vasile luta" <elsile69@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlassian-jira: 8.7.1 -> 8.8.0
Date: Fri, 20 Mar 2020 17:32:48 +0000
Message-ID: <83014.patch.097479d0f3bf@nixpkgs.nixlore.dev>
In-Reply-To: <83014@nixpkgs.nixlore.dev>
References: <83014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83014/commits/097479d0f3bfa35acd9c9e18e66f63e3c94d3934
X-GitHub-Login: basilgood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update package;
fix awk dependency when services.jira.jrePackage = pkgs.jdk11
---
 pkgs/servers/atlassian/jira.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
index 611db53d6458..90a937fae7a2 100644
--- a/pkgs/servers/atlassian/jira.nix
+++ b/pkgs/servers/atlassian/jira.nix
@@ -1,17 +1,23 @@
-{ stdenv, lib, fetchurl
+{ stdenv
+, lib
+, fetchurl
+, makeWrapper
+, gawk
 , enableSSO ? false
 , crowdProperties ? null
 }:
 
 stdenv.mkDerivation rec {
   pname = "atlassian-jira";
-  version = "8.7.1";
+  version = "8.8.0";
 
   src = fetchurl {
     url = "https://product-downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
-    sha256 = "0f46j94xjb5a5f74fsykjif64s9w2yd9ccy9098yrzaa8lbwdgpz";
+    sha256 = "1gn0iknli8pi3c3kxb8hdn19wzn2fx0193ppf0niw3cqf1h2c5cz";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   buildPhase = ''
     mv conf/server.xml conf/server.xml.dist
     ln -sf /run/atlassian-jira/server.xml conf/server.xml
@@ -30,6 +36,9 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     cp -rva . $out
+    for f in $out/bin/*.sh; do
+      wrapProgram $f --prefix PATH : ${stdenv.lib.makeBinPath [ gawk ]}
+    done
   '';
 
   meta = with stdenv.lib; {
