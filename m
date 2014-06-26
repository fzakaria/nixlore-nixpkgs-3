From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/95] maven: cosmetic changes in expression
Date: Thu, 26 Jun 2014 01:45:21 +0000
Message-ID: <3085.patch.f9a138049504@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/f9a138049504c7ae3658b1bfd812f60b9e2234c8
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace hard tabs with space. Add some whitespace between lines.
---
 pkgs/misc/maven/default.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/maven/default.nix b/pkgs/misc/maven/default.nix
index ec2b57e222a0..287f638150ab 100644
--- a/pkgs/misc/maven/default.nix
+++ b/pkgs/misc/maven/default.nix
@@ -1,15 +1,18 @@
-{stdenv, fetchurl, jdk, makeWrapper}:
+{ stdenv, fetchurl, jdk, makeWrapper }:
 
 assert jdk != null;
 
 stdenv.mkDerivation {
-	name = "apache-maven-3.0.4";
-	builder = ./builder.sh;
-	src = fetchurl {
-		url = mirror://apache/maven/binaries/apache-maven-3.0.4-bin.tar.gz;
-		sha256 = "0bxa7x8ifm8590nxifhsh3sxzm6aicbczyx21vibg3606ih8fnnk";
-	};
-	
-        buildInputs = [makeWrapper]; 
-	inherit jdk;
+  name = "apache-maven-3.0.4";
+
+  builder = ./builder.sh;
+
+  src = fetchurl {
+    url = mirror://apache/maven/binaries/apache-maven-3.0.4-bin.tar.gz;
+    sha256 = "0bxa7x8ifm8590nxifhsh3sxzm6aicbczyx21vibg3606ih8fnnk";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  inherit jdk;
 }
