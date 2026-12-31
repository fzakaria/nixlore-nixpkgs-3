From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atlauncher: 3.4.43.1 -> 3.4.44.0
Date: Thu, 31 Dec 2026 13:01:17 +0000
Message-ID: <609807.patch.fae54043edb8@nixpkgs.nixlore.dev>
In-Reply-To: <609807@nixpkgs.nixlore.dev>
References: <609807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609807/commits/fae54043edb8224ea9b14531d23970e65928f354
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/at/atlauncher/deps.json   | 11 +++++++++++
 pkgs/by-name/at/atlauncher/package.nix | 20 ++++++++++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/deps.json b/pkgs/by-name/at/atlauncher/deps.json
index cbe79d61ff5c..ef6f79de7324 100644
--- a/pkgs/by-name/at/atlauncher/deps.json
+++ b/pkgs/by-name/at/atlauncher/deps.json
@@ -871,13 +871,24 @@
    "jar": "sha256-OnAkDefNzeBOfFBMIyfXA1ucJa4CBogeO/TmeYonPtg=",
    "pom": "sha256-taLP9kNoHeFof8QKzSUf7v38oj5nPgSfs8NpK1NSbUs="
   },
+  "net/bytebuddy#byte-buddy-agent/1.15.11": {
+   "jar": "sha256-MW0sB5XCpNTEdW8ub5NJg3x0MKw04Ed+rYdNBfXMGeU=",
+   "pom": "sha256-tfoTlvFHl7jYCIJ+d0O6il8gO0iJvjLklj1EvV7XWag="
+  },
   "net/bytebuddy#byte-buddy-parent/1.12.19": {
    "pom": "sha256-cqtv70CegSkh9HKLPEtu9PpTvCX6uwSI/CyuNnNotU0="
   },
+  "net/bytebuddy#byte-buddy-parent/1.15.11": {
+   "pom": "sha256-jcUZ16PnkhEqfNhB6vvsTwDbxjPQha3SDEXwq0dspJY="
+  },
   "net/bytebuddy#byte-buddy/1.12.19": {
    "jar": "sha256-AwcEE55G8yw40nBg7e6eBnawoP/4qL5TRhUVFUuop74=",
    "pom": "sha256-Q1+4Zkqpt+EgyN1scH1Or6ZC+iYt/21eP3HcJcaeies="
   },
+  "net/bytebuddy#byte-buddy/1.15.11": {
+   "jar": "sha256-+giZiq4ee9roO94HEsUOhETXHA4MGWuyJHrejUrQ65A=",
+   "pom": "sha256-IFuLJUGWcX6B2tZyu4aacZr8lt8pf5fYEe/+H0NlPa4="
+  },
   "net/freeutils#jlhttp/3.2": {
    "jar": "sha256-DvP0yOw9g9+E58KFQ55bqPz+rVSBrYVP8Zb6wOAA8n4=",
    "pom": "sha256-8PYS4/ydGcpAKb/bAXPit5M3H/Ozv+//DOKmRv4mSSc="
diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 7a3b222bcf5e..53aaf53fe000 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -2,7 +2,7 @@
   desktopToDarwinBundle,
   fetchFromGitHub,
   gradle_8,
-  jdk17_headless,
+  jdk17,
   jre,
   lib,
   makeWrapper,
@@ -30,13 +30,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.43.1";
+  version = "3.4.44.0";
 
   src = fetchFromGitHub {
     owner = "ATLauncher";
     repo = "ATLauncher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6XTPPGzCBfbpM7XOLCseW7c4P8V5Df9YQ6dvhNszXzo=";
+    hash = "sha256-KVYeuQWN00t2HGmQSoHN+D7c6bmxja0qC8T8tqWQvUY=";
   };
 
   patches = [
@@ -48,6 +48,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # nixpkgs only builds the jar
   ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ ./remove-macappbundle.patch ];
 
+  # this test measures text, but the darwin sandbox has no access to the system fonts
+  postPatch = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    cat >> build.gradle << 'EOF'
+    test {
+        filter {
+            excludeTestsMatching("com.atlauncher.gui.components.ConsoleTest.wrappedLinesStayInOrderAcrossWindowEdges")
+        }
+    }
+    EOF
+  '';
+
   nativeBuildInputs = [
     gradle
     makeWrapper
@@ -74,7 +85,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   gradleUpdateTask = "${finalAttrs.gradleBuildTask} test";
 
   gradleFlags = [
-    "-Dorg.gradle.java.home=${jdk17_headless.home}"
+    # the tests render text, which the headless JDK can't do
+    "-Dorg.gradle.java.home=${jdk17.home}"
   ];
 
   installPhase =
