From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] tomcat: 7.0.68 -> 7.0.70, 8.0.32 -> 8.0.37, init 8.5.5, init 9.0.0.M10
Date: Fri, 07 Oct 2016 10:09:50 +0000
Message-ID: <19321.patch.3d0cd8e69464@nixpkgs.nixlore.dev>
In-Reply-To: <19321@nixpkgs.nixlore.dev>
References: <19321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19321/commits/3d0cd8e69464bcbbf1b5a4b7598b266014a0132c
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8511ddc89a7a5e1ca3de43e4f7d089d163625056)
---
 pkgs/servers/http/tomcat/default.nix | 20 ++++++++++++++++----
 pkgs/top-level/all-packages.nix      |  4 +++-
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 70d39e7216e8..58272776b3d8 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -37,14 +37,26 @@ in {
 
   tomcat7 = common {
     versionMajor = "7";
-    versionMinor = "0.68";
-    sha256 = "1q5qgci5ia25zqa1k1n2xzarsgk1317ya89mfgg0fmi65x1046ic";
+    versionMinor = "0.70";
+    sha256 = "0x4chqb7kkmadmhf2hlank856hw2vpgjl14fak74ybimlcb3dwqk";
   };
 
   tomcat8 = common {
     versionMajor = "8";
-    versionMinor = "0.32";
-    sha256 = "1f59x5z8qf4rzy49m8d5ifi4h1ghkz5r33l3i67sib414h7jc8vy";
+    versionMinor = "0.37";
+    sha256 = "0f9d4yxjzwdrayj5l3jyiclnmpb5lffvmsnp54qpf6m3gm7cj5i6";
   };
 
+  tomcat85 = common {
+    versionMajor = "8";
+    versionMinor = "5.5";
+    sha256 = "0idfxjrw5q45f531gyjnv6xjkbj9nhy2v1w4z7558z96230a0fqj";
+  };
+  
+  tomcatUnstable = common {
+    versionMajor = "9";
+    versionMinor = "0.0.M10";
+    sha256 = "0p3pqwz9zjvr9w73divsyaa53mbazf0icxfs06wvgxsvkbgj5gq9";
+  };
+  
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c9373edff0f..26b695edf511 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10716,7 +10716,9 @@ in
   inherit (callPackages ../servers/http/tomcat { })
     tomcat6
     tomcat7
-    tomcat8;
+    tomcat8
+    tomcat85
+    tomcatUnstable;
 
   tomcat_mysql_jdbc = callPackage ../servers/http/tomcat/jdbc/mysql { };
 
