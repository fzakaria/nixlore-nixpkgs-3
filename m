From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: Require libstdc++.so.6
Date: Wed, 23 Dec 2015 22:28:01 +0000
Message-ID: <11915.patch.0017ecd28038@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915/commits/0017ecd2803805cbeef74d58111bde21c3f22472
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 8e517930cfcc..c7fce2f1cd70 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -12,7 +12,8 @@ rec {
       test -f $gradle_launcher_jar
       makeWrapper ${jdk}/bin/java $out/bin/gradle \
         --set JAVA_HOME ${jdk} \
-        --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"
+        --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain" \
+        --suffix LD_LIBRARY_PATH : ${stdenv.cc.cc}/lib
     '';
 
     phases = "unpackPhase installPhase";
