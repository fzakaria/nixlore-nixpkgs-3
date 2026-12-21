From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptomator-cli: 0.6.2 -> 0.7.1
Date: Mon, 21 Dec 2026 10:51:18 +0000
Message-ID: <605434.patch.4dec60b34fee@nixpkgs.nixlore.dev>
In-Reply-To: <605434@nixpkgs.nixlore.dev>
References: <605434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605434/commits/4dec60b34feee97031aefc35279e45778a75a1a9
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptomator-cli/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
index f9395dcbd7a7..0762070d0073 100644
--- a/pkgs/by-name/cr/cryptomator-cli/package.nix
+++ b/pkgs/by-name/cr/cryptomator-cli/package.nix
@@ -2,7 +2,7 @@
   fetchFromGitHub,
   fuse3,
   installShellFiles,
-  zulu25,
+  zulu27,
   lib,
   makeShellWrapper,
   maven,
@@ -12,22 +12,22 @@
 }:
 
 let
-  jdk = zulu25;
+  jdk = zulu27;
 in
 maven.buildMavenPackage rec {
   pname = "cryptomator-cli";
-  version = "0.6.2";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cli";
     tag = version;
-    hash = "sha256-rwARleKktGXmumIBmrPrfls4EywBqGBxOaB8/ka5ds0=";
+    hash = "sha256-7sfPoHgtv+HrNAFNh14em1iEEjlYkCEoiMSxVrLbwUM=";
   };
 
   mvnJdk = jdk;
   mvnParameters = "-Dmaven.test.skip=true";
-  mvnHash = "sha256-ktG/y+m63Yb75X1RlOt1WjmyyWlu88YGta5cdUtNvIE=";
+  mvnHash = "sha256-VBTH4U/kIS3IeaKrFJPRJgK0L39oyxraNEuKZzURK1I=";
 
   env = {
     APP_VERSION = version;
@@ -44,11 +44,10 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin/ $out/share/cryptomator-cli/libs/ $out/share/cryptomator-cli/mods/
+    mkdir -p $out/bin/ $out/share/cryptomator-cli/mods/
     mkdir -p $out/share/bash-completion/completions/
 
     # Copy dependencies
-    cp target/libs/* $out/share/cryptomator-cli/libs/
     cp target/mods/* target/cryptomator-cli-*.jar $out/share/cryptomator-cli/mods/
 
     installShellCompletion --bash target/cryptomator-cli_completion.sh
@@ -65,8 +64,7 @@ maven.buildMavenPackage rec {
 
     # Create wrapper script
     makeShellWrapper ${jdk}/bin/java $out/bin/cryptomator-cli \
-      --add-flags "--enable-native-access=$NATIVE_ACCESS_PACKAGE,org.fusesource.jansi" \
-      --add-flags "--class-path '$out/share/cryptomator-cli/libs/*'" \
+      --add-flags "--enable-native-access=$NATIVE_ACCESS_PACKAGE,org.cryptomator.frontend.fuse,org.fusesource.jansi" \
       --add-flags "--module-path '$out/share/cryptomator-cli/mods'" \
       --add-flags "-Dfile.encoding='utf-8'" \
       --add-flags "-Dorg.cryptomator.cli.version='${version}'" \
