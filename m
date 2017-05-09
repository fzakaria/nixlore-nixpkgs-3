From: =?utf-8?q?Bj=C3=B6rn_Andersson?= <ba@sanitarium.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idea-ultimate: 2017.1.1 -> 2017.1.2
Date: Tue, 09 May 2017 08:44:23 +0000
Message-ID: <25638.patch.5fdc93b0c610@nixpkgs.nixlore.dev>
In-Reply-To: <25638@nixpkgs.nixlore.dev>
References: <25638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25638/commits/5fdc93b0c6107ff952b033d876f0c29a5ba1ce37
X-GitHub-Login: gaqzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to using the no-jdk version which is ~80MB smaller since we're using the
Nix JDK.
---
 pkgs/applications/editors/jetbrains/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 13af20d5f45c..cffb44730c64 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -269,12 +269,12 @@ in
 
   idea-ultimate = buildIdea rec {
     name = "idea-ultimate-${version}";
-    version = "2017.1.1";
+    version = "2017.1.2";
     description = "Integrated Development Environment (IDE) by Jetbrains, requires paid license";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
-      url = "https://download.jetbrains.com/idea/ideaIU-${version}.tar.gz";
-      sha256 = "18z9kv2nk8fgpns8r4ra39hs4d2v3knnwv9a996wrrbsfc9if8lp";
+      url = "https://download.jetbrains.com/idea/ideaIU-${version}-no-jdk.tar.gz";
+      sha256 = "03p5946j8m1v2ca21fz4cy4d90y6ksb8xcgd6ff7g15lg46hpjsm";
     };
     wmClass = "jetbrains-idea";
   };
