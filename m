From: "Rohan Datar" <me@rohandatar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkl: skip unused native source archives during dependency updates
Date: Tue, 17 Nov 2026 06:34:24 +0000
Message-ID: <589352.patch.0b669be85b41@nixpkgs.nixlore.dev>
In-Reply-To: <589352@nixpkgs.nixlore.dev>
References: <589352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589352/commits/0b669be85b41eda4818d7fc50cd00cc9c4f0edd8
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Albedo (gpt-6.1-sol)
---
 pkgs/by-name/pk/pkl/deps.json          | 11 -----------
 pkgs/by-name/pk/pkl/update-deps.gradle | 12 +++++++++---
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pk/pkl/deps.json b/pkgs/by-name/pk/pkl/deps.json
index 327419f4a64e..352e915dea25 100644
--- a/pkgs/by-name/pk/pkl/deps.json
+++ b/pkgs/by-name/pk/pkl/deps.json
@@ -1,17 +1,6 @@
 {
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
- "https://github.com": {
-  "madler/zlib/archive/refs/tags/v1.2.13": {
-   "tar.gz": "sha256-FSWVKgpWdYF5JhOpcjMz1/jMILh6gfkg+4vH4/IlFCg="
-  },
-  "openjdk/jdk25u/archive/refs/tags/jdk-25.0.4-ga": {
-   "tar.gz": "sha256-hZNPRev94AJKduPc6GIYI2w3Emh2ib8A8kxVmsHtDmo="
-  },
-  "oracle/graal/archive/refs/tags/vm-25.2.4": {
-   "tar.gz": "sha256-LyJqef3dEZdJ4VxC2uv96NumUwJAzcypp7n+k8TMpaU="
-  }
- },
  "https://plugins.gradle.org/m2": {
   "com/google/protobuf#com.google.protobuf.gradle.plugin/0.10.0": {
    "pom": "sha256-uOyRzrHqIMBUC7oI9lTRsOgqLL5X8PvyyA9qnf1TEmM="
diff --git a/pkgs/by-name/pk/pkl/update-deps.gradle b/pkgs/by-name/pk/pkl/update-deps.gradle
index c690e14cff21..1d71f21a00b3 100644
--- a/pkgs/by-name/pk/pkl/update-deps.gradle
+++ b/pkgs/by-name/pk/pkl/update-deps.gradle
@@ -3,10 +3,16 @@ import org.gradle.api.artifacts.VersionCatalogsExtension
 // Only used by Nix's dependency collector, not by the package build.
 gradle.projectsEvaluated {
     rootProject.allprojects {
-        // Neither artifact is used by the JVM CLI, and both are unavailable
-        // from the repositories configured by upstream.
+        // Native source bundles and Shadow's R8 shrinker are not needed
+        // to build the JVM CLI.
         configurations.matching {
-            it.name in ['muslSourcesTarball', 'shadowR8']
+            it.name in [
+                'openJdkSourcesTarball',
+                'graalSourcesTarball',
+                'muslSourcesTarball',
+                'zlibSourcesTarball',
+                'shadowR8',
+            ]
         }.configureEach {
             canBeResolved = false
         }
