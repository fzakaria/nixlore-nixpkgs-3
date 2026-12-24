From: "Aled Lorans" <alorans@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq2: 2.1.14 -> 2.1.16
Date: Thu, 24 Dec 2026 23:20:44 +0000
Message-ID: <607081.patch.db60e5f3f18c@nixpkgs.nixlore.dev>
In-Reply-To: <607081@nixpkgs.nixlore.dev>
References: <607081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607081/commits/db60e5f3f18c7d8634ef3db7a78eb92cc1143cb0
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisq2/package.nix | 58 ++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index cffcf06a56f4..12576a33b220 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -11,10 +11,13 @@
   writeShellScript,
   tor,
   zip,
+  unzip,
   gnupg,
   coreutils,
   gnugrep,
   gnused,
+  pkgsStatic,
+  torsocks,
 
   # Used by the bundled webcam-app
   libv4l,
@@ -22,15 +25,17 @@
   # Used by the testing package bisq2-webcam-app
   callPackage,
   socat,
-  unzip,
 }:
 
 let
-  version = "2.1.14";
+  version = "2.1.16";
 
   jdk = zulu25.override { enableJavaFX = true; };
 
+  # TODO: -XX arguments can be removed once Zulu with JavaFX adopts the java4shell CVE fix in 25.0.5.1
   argumentFile = builtins.toFile "app.args" ''
+    -XX:+UnlockDiagnosticVMOptions
+    -XX:-UseBASE64Intrinsics
     -Djpackage.app-version=${version}
     -classpath
     @out@/lib/app/desktop-app-launcher.jar:@classpath@
@@ -68,6 +73,22 @@ let
     stdenv.cc.cc
     libv4l
   ];
+
+  staticTor =
+    (pkgsStatic.tor.override {
+      # There is no version of systemd libraries for *-unknown-linux-musl (what pkgsStatic uses).
+      systemdLibs = null;
+      # Bisq doen't use torsocks but the Tor package needs it to complete the build.
+      inherit torsocks;
+    }).overrideAttrs
+      (old: {
+        # Set all these options to force a truly static Tor binary
+        env = removeAttrs (old.env or { }) [ "NIX_CFLAGS_LINK" ];
+        LDFLAGS = (old.LDFLAGS or "") + " -static";
+
+        # Don't run the Tor test suite.
+        doCheck = false;
+      });
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit version;
@@ -77,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   # nixpkgs-update: no auto update
   src = fetchurl {
     url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb";
-    hash = "sha256-Tp+0+XSnqlG736mpWoXleHi80j7Xq61iJ+unEUuVh0E=";
+    hash = "sha256-SU7eUSesH7AZ2Znt4r8hZpcQJiVhx2vx+RH1tj1faPY=";
 
     # Verify the upstream Debian package prior to extraction.
     # See https://bisq.wiki/Bisq_2#Installation
@@ -102,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   signature = fetchurl {
     url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb.asc";
-    hash = "sha256-Ia6Ps2ftzmquTQmDSg+Tr26yPdnvUqhRAlUmGOg+lEk=";
+    hash = "sha256-Ht4wO+oZt8mnGfN+S+kVGvo5IoFELBo0t/ERsTwhJsU=";
   };
 
   nativeBuildInputs = [
@@ -111,6 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
     makeBinaryWrapper
     zip
+    unzip
     gnupg
     gnugrep
     gnused
@@ -147,12 +169,21 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildPhase = ''
-    # Replace the Tor binary embedded in tor.jar (which is in the zip archive tor.zip)
-    # with the Tor binary from Nixpkgs.
-
-    makeWrapper ${lib.getExe' tor "tor"} ./tor
-    zip tor.zip ./tor
-    zip opt/bisq2/lib/app/tor.jar tor.zip
+    # Replace the embedded Tor binary with the Tor binary from Nixpkgs.
+
+    # Match tor-[version].jar paths.
+    torJar=$(echo $PWD/opt/bisq2/lib/app/tor-[0-9]*.jar)
+    unzip -p "$torJar" tor.zip > tor.zip
+
+    # Tor runs inside a sandbox so we have to copy it into the allowed paths,
+    # not makeWrapper which links to the nix store.
+    cp ${lib.getExe' staticTor "tor"} ./tor
+    # To make the build deterministic, use -X and set times to date epoch with zip.
+    touch -d "@$SOURCE_DATE_EPOCH" tor
+    zip -d tor.zip 'lib*.so*'
+    zip -X tor.zip tor
+    touch -d "@$SOURCE_DATE_EPOCH" tor.zip
+    zip -X "$torJar" tor.zip
   '';
 
   installPhase = ''
@@ -175,7 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n
-      magick convert opt/bisq2/lib/Bisq2.png -resize $size bisq2.png
+      magick opt/bisq2/lib/Bisq2.png -resize $size bisq2.png
       install -Dm644 -t $out/share/icons/hicolor/$size/apps bisq2.png
     done;
 
@@ -199,7 +230,10 @@ stdenv.mkDerivation (finalAttrs: {
       binaryBytecode
     ];
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emmanuelrosa ];
+    maintainers = with lib.maintainers; [
+      emmanuelrosa
+      alorans
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
