From: "bessonm" <besson.mael@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: Wrap mvnDebug for convenience
Date: Mon, 22 Jul 2019 18:36:49 +0000
Message-ID: <65278.patch.04c1ca24a97a@nixpkgs.nixlore.dev>
In-Reply-To: <65278@nixpkgs.nixlore.dev>
References: <65278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65278/commits/04c1ca24a97a79f1c737c434bc6d08339814721e
X-GitHub-Login: bessonm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/apache-maven/builder.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/apache-maven/builder.sh b/pkgs/development/tools/build-managers/apache-maven/builder.sh
index 8d06352b1356..6755188dd9cd 100644
--- a/pkgs/development/tools/build-managers/apache-maven/builder.sh
+++ b/pkgs/development/tools/build-managers/apache-maven/builder.sh
@@ -6,6 +6,7 @@ mkdir -p $out/maven
 cp -r $name/* $out/maven
 
 makeWrapper $out/maven/bin/mvn $out/bin/mvn --set JAVA_HOME "$jdk"
+makeWrapper $out/maven/bin/mvnDebug $out/bin/mvnDebug --set JAVA_HOME "$jdk"
 
 # Add the maven-axis and JIRA plugin by default when using maven 1.x
 if [ -e $out/maven/bin/maven ]
