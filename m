From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gradle: make Java use the IPv4 stack on darwin
Date: Sun, 13 Dec 2026 20:27:05 +0000
Message-ID: <602002.patch.df88ffd2a195@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/df88ffd2a195e62c92fbe6dd5a48acda1df02381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../tools/build-managers/gradle/default.nix          |  8 +++++++-
 .../tools/build-managers/gradle/init-darwin.gradle   | 12 ++++++++++++
 .../tools/build-managers/gradle/setup-hook-darwin.sh |  9 +++++++++
 3 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/build-managers/gradle/init-darwin.gradle
 create mode 100644 pkgs/development/tools/build-managers/gradle/setup-hook-darwin.sh

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 2e6877f95fc8..54b96df789fa 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -13,6 +13,7 @@ let
   wrapGradle =
     {
       lib,
+      stdenv,
       callPackage,
       mitm-cache,
       replaceVars,
@@ -45,7 +46,12 @@ let
                 inherit (gradle) jdk;
                 init_script = "${./init-build.gradle}";
               })
-            ];
+            ]
+            ++ lib.optional stdenv.hostPlatform.isDarwin (
+              replaceVars ./setup-hook-darwin.sh {
+                init_script_darwin = "${./init-darwin.gradle}";
+              }
+            );
           })
         )
         gradle
diff --git a/pkgs/development/tools/build-managers/gradle/init-darwin.gradle b/pkgs/development/tools/build-managers/gradle/init-darwin.gradle
new file mode 100644
index 000000000000..46f0217d7f1c
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/init-darwin.gradle
@@ -0,0 +1,12 @@
+// Checkstyle, PMD and CodeNarc run in Gradle worker daemons, which start with
+// an empty environment.  JAVA_TOOL_OPTIONS does not reach them, so they cannot
+// connect to the build in the Darwin sandbox.
+allprojects {
+    [
+        org.gradle.api.plugins.quality.Checkstyle,
+        org.gradle.api.plugins.quality.CodeNarc,
+        org.gradle.api.plugins.quality.Pmd,
+    ].each { type ->
+        tasks.withType(type).configureEach { enabled = false }
+    }
+}
diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook-darwin.sh b/pkgs/development/tools/build-managers/gradle/setup-hook-darwin.sh
new file mode 100644
index 000000000000..fb1950429f62
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/setup-hook-darwin.sh
@@ -0,0 +1,9 @@
+# The Darwin sandbox refuses loopback connections made through the IPv4-mapped
+# IPv6 sockets that Java opens by default, which breaks the connection of the
+# Gradle client to its daemon and of test workers to the build.
+gradleDarwinConfigureHook() {
+    export JAVA_TOOL_OPTIONS="${JAVA_TOOL_OPTIONS:+$JAVA_TOOL_OPTIONS }-Djava.net.preferIPv4Stack=true"
+    gradleFlagsArray+=(--init-script @init_script_darwin@)
+}
+
+preConfigureHooks=(gradleDarwinConfigureHook "${preConfigureHooks[@]}")
