From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] atlauncher: fix darwin build
Date: Sun, 29 Nov 2026 22:47:07 +0000
Message-ID: <595266.patch.7283d83e0771@nixpkgs.nixlore.dev>
In-Reply-To: <595266@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266/commits/7283d83e0771919668b175621224a34f7acdecaa
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129224707.8xkZHAFF2PlHVEmiaNCTbaCcpyJWUbQ5xsnbHZqgU2s@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/at/atlauncher/package.nix        | 37 +++++++----
 .../at/atlauncher/remove-macappbundle.patch   | 63 +++++++++++++++++++
 2 files changed, 87 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/at/atlauncher/remove-macappbundle.patch

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 0c16febcb72c..f36f270c1108 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -40,7 +40,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Launch4j does not publish the Linux workdir artifact selected on aarch64.
     # Nixpkgs only needs the cross-platform jar, so remove the Windows exe task.
     ./remove-launch4j.patch
-  ];
+  ]
+  # the app bundle plugin looks up /usr/libexec/java_home when applied on macOS,
+  # nixpkgs only builds the jar
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ ./remove-macappbundle.patch ];
 
   nativeBuildInputs = [
     gradle
@@ -52,6 +55,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     data = ./deps.json;
   };
 
+  # gradle's mitm-cache proxy and daemon listen on localhost
+  __darwinAllowLocalNetworking = true;
+  # Java's dual-stack sockets prevent Gradle from connecting to its daemon
+  # inside the Darwin sandbox
+  env = lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   doCheck = true;
 
   gradleBuildTask = "shadowJar";
@@ -64,17 +75,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   installPhase =
     let
-      runtimeLibraries = [
-        libglvnd
-        libpulseaudio
-        udev
-        libx11
-        libxcursor
-        libxxf86vm
-      ]
-      ++ lib.optional gamemodeSupport gamemode.lib
-      ++ lib.optional textToSpeechSupport flite
-      ++ additionalLibs;
+      runtimeLibraries =
+        lib.optionals stdenvNoCC.hostPlatform.isLinux [
+          libglvnd
+          libpulseaudio
+          udev
+          libx11
+          libxcursor
+          libxxf86vm
+        ]
+        ++ lib.optional gamemodeSupport gamemode.lib
+        ++ lib.optional textToSpeechSupport flite
+        ++ additionalLibs;
     in
     ''
       runHook preInstall
@@ -103,7 +115,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
 
   meta = {
-    broken = stdenvNoCC.hostPlatform.isDarwin; # https://github.com/NixOS/nixpkgs/issues/356259
     changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Simple and easy to use Minecraft launcher which contains many different modpacks for you to choose from and play";
     downloadPage = "https://atlauncher.com/downloads";
diff --git a/pkgs/by-name/at/atlauncher/remove-macappbundle.patch b/pkgs/by-name/at/atlauncher/remove-macappbundle.patch
new file mode 100644
index 000000000000..13e8d048e94d
--- /dev/null
+++ b/pkgs/by-name/at/atlauncher/remove-macappbundle.patch
@@ -0,0 +1,63 @@
+diff --git a/build.gradle b/build.gradle
+index d94ce3a..6385e1f 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -23,7 +23,6 @@ plugins {
+ 
+     id 'org.cadixdev.licenser' version '0.6.1'
+     id 'com.adarshr.test-logger' version '4.0.0'
+-    id 'edu.sc.seis.macAppBundle' version '2.3.0'
+     id 'de.undercouch.download' version '5.6.0'
+     id 'com.github.johnrengelman.shadow' version '8.1.1'
+     id 'com.github.ben-manes.versions' version '0.52.0'
+@@ -277,25 +276,6 @@ shadowJar {
+     archiveClassifier.set('')
+ }
+ 
+-macAppBundle {
+-    mainClassName = 'com.atlauncher.App'
+-    appName = 'ATLauncher'
+-    appStyle = 'universalJavaApplicationStub'
+-    runtimeConfigurationName = 'shadow'
+-    jarTask = 'shadowJar'
+-    icon = 'src/main/resources/assets/image/icon.icns'
+-    javaProperties.put('user.dir', '$APP_ROOT/Contents/Java')
+-    javaProperties.put('apple.laf.useScreenMenuBar', 'true')
+-    javaExtras.put("-Djna.nosys", "true")
+-    javaExtras.put("-Djava.net.preferIPv4Stack", "true")
+-    javaExtras.put("-Dawt.useSystemAAFontSettings", "on")
+-    javaExtras.put("-Dswing.aatext", "true")
+-    bundleExtras.put("JVMVersion", project.targetCompatibility.toString() + "+")
+-}
+-
+-copyToResourcesJava {
+-    rename("ATLauncher-${project.version}.jar", "ATLauncher.jar")
+-}
+ 
+ def currentYear() {
+     def df = new SimpleDateFormat("yyyy")
+@@ -340,18 +320,6 @@ tasks.register('prepareTestLauncher', Jar) {
+     }
+ }
+ 
+-task createMacApp(type: Zip) {
+-    dependsOn createApp, shadowJar, downloadNewerUniversalJavaApplicationStub
+-    from("$buildDir/macApp") {
+-        include "${project.name}.app/**"
+-        exclude "${project.name}.app/Contents/MacOS"
+-    }
+-    from("$buildDir/macApp") {
+-        include "${project.name}.app/Contents/MacOS/**"
+-        fileMode 0777
+-    }
+-    archiveFileName = "${project.name}-${project.version}.zip"
+-}
+ 
+ task generateThirdPartyLibraries {
+     doLast {
+@@ -393,5 +361,3 @@ tasks.named("dependencyUpdates").configure {
+ build.finalizedBy copyArtifacts
+ shadowJar.dependsOn jar
+ startScripts.dependsOn shadowJar
+-createAppZip.dependsOn downloadNewerUniversalJavaApplicationStub
+-createDmg.dependsOn downloadNewerUniversalJavaApplicationStub
