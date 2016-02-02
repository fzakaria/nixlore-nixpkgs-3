From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] compiler dependencies
Date: Tue, 02 Feb 2016 15:16:03 +0000
Message-ID: <12770.patch.98de7e22c782@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/98de7e22c782c0a8a085b5fc6b317626ec9f1df0
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-plugins/maven-compiler-plugin/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
index c7b157cb34f4..09e61fb48b16 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "18klzifbj6kkrj0a181hzp6j4kgfgh7paqla5h79l285dkr7i7sk";
     };
-    mavenDeps = [ mavenPlugins8 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenResources26Jar apacheParent3 mavenParent5 mavenPlugins8 ];
     m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.0.2";
   };
 
