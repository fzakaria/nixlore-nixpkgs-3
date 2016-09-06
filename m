From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tomcat5: 5.0.27 -> 5.5.36
Date: Tue, 06 Sep 2016 00:37:36 +0000
Message-ID: <18345.patch.5018a64a6d8f@nixpkgs.nixlore.dev>
In-Reply-To: <18345@nixpkgs.nixlore.dev>
References: <18345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18345/commits/5018a64a6d8f34968ac72897fcea11f666d10136
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/5.0.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/tomcat/5.0.nix b/pkgs/servers/http/tomcat/5.0.nix
index 69ea42b8d58c..03550b0cf19a 100644
--- a/pkgs/servers/http/tomcat/5.0.nix
+++ b/pkgs/servers/http/tomcat/5.0.nix
@@ -1,14 +1,16 @@
 {stdenv, fetchurl, jdk}:
 
+let version = "5.5.36"; in
+
 stdenv.mkDerivation {
 
-  name = "jakarta-tomcat-5.0.27";
+  name = "jakarta-tomcat-${version}";
 
   builder = ./builder.sh;
 
   src = fetchurl {
-    url = https://archive.apache.org/dist/tomcat/tomcat-5/archive/v5.0.27/bin/jakarta-tomcat-5.0.27.tar.gz;
-    sha256 = "0y3xfzb3wch359c6w0a2npxbj3vasrmr5jlvws8m08qn8d5wjgw7";
+    url = "https://archive.apache.org/dist/tomcat/tomcat-5/v${version}/bin/apache-tomcat-${version}.tar.gz";
+    sha256 = "01mzvh53wrs1p2ym765jwd00gl6kn8f9k3nhdrnhdqr8dhimfb2p";
   };
 
   inherit jdk;
