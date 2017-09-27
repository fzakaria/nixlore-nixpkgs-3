From: "Timo Kaufmann" <eisfreak7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sqldeveloper: 4.1.1 -> 17.2.0
Date: Wed, 27 Sep 2017 23:40:33 +0000
Message-ID: <29882.patch.18774fb82b5f@nixpkgs.nixlore.dev>
In-Reply-To: <29882@nixpkgs.nixlore.dev>
References: <29882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29882/commits/18774fb82b5f3a2bce5d0aba9fd565c0b3021c0d
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/sqldeveloper/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/sqldeveloper/default.nix b/pkgs/development/tools/database/sqldeveloper/default.nix
index 9f321ee33097..929aeb23e6d6 100644
--- a/pkgs/development/tools/database/sqldeveloper/default.nix
+++ b/pkgs/development/tools/database/sqldeveloper/default.nix
@@ -1,12 +1,13 @@
 { stdenv, makeWrapper, requireFile, unzip, openjdk }:
 
 stdenv.mkDerivation rec {
-  name = "sqldeveloper-4.1.1.19.59";
+  name = "sqldeveloper-17.2.0.188.1159";
 
   src = requireFile {
     name = "${name}-no-jre.zip";
     url = "http://www.oracle.com/technetwork/developer-tools/sql-developer/downloads/";
-    sha256 = "1dbbqlz11zps9w5qvzlcv5rdv43s25c3mbzf8il1px4m2j33y3rv";
+	/* Actual direct link (would it be allowed to give that link?): http://download.oracle.com/otn/java/sqldeveloper/sqldeveloper-17.2.0.188.1159-no-jre.zip */
+    sha256 = "03960705fabc7b3fa98d55a31ee6a17f783b8c8b01462613c6b6a699e8cae4d5";
   };
 
   buildInputs = [ makeWrapper unzip ];
