From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.jdk: fix specifying vendor version string
Date: Fri, 25 Dec 2026 22:11:45 +0000
Message-ID: <607415.patch.0364b52c23bb@nixpkgs.nixlore.dev>
In-Reply-To: <607415@nixpkgs.nixlore.dev>
References: <607415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607415/commits/0364b52c23bbaed4ada931c26b2194783e052219
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225221145.X8c_uHtPJqQaMPenZy7lzhW6GiVo_qNMyoWoaMhdNQg@z>

---
 pkgs/development/compilers/jetbrains-jdk/common.nix  | 12 +++++-------
 pkgs/development/compilers/jetbrains-jdk/default.nix |  1 -
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index f9453196934a..f2f8f2d56344 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -39,7 +39,6 @@
   srcHash,
   jcefPackage ? null,
   extraBuildPhase ? "",
-  vendorVersionString ? null,
   extraConfigureFlags ? [ ],
   extraNativeBuildInputs ? [ ],
   extraBuildInputs ? [ ],
@@ -57,6 +56,7 @@ let
   cpu = stdenv.hostPlatform.parsed.cpu.name;
   version = "${javaVersion}-b${build}";
   openjdkTag = "jbr-release-${javaVersion}b${build}";
+  vendorVersionString = "nix/JBR-${version}${lib.optionalString withJcef "-jcef"}";
 in
 jdk.overrideAttrs (oldAttrs: {
   pname = "jetbrains-jdk" + lib.optionalString withJcef "-jcef";
@@ -103,12 +103,10 @@ jdk.overrideAttrs (oldAttrs: {
         --host=*)
           # intentionally omit flag
           ;;
-        ${lib.optionalString (vendorVersionString != null) ''
-          --with-vendor-version-string=*)
-            # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
-            realConfigureFlags+=('--with-vendor-version-string="${vendorVersionString}"')
-            ;;
-        ''}
+        --with-vendor-version-string=*)
+          # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
+          realConfigureFlags+=('--with-vendor-version-string="${vendorVersionString}"')
+          ;;
         *)
           realConfigureFlags+=("$configureFlag")
           ;;
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index a2e0335c2515..37c317a9aa10 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -53,7 +53,6 @@ callPackage ./common.nix
           "--with-speechd-include=/usr/include/speech-dispatcher" \
           "--with-speechd-include=${lib.getDev speechd-minimal}/include/speech-dispatcher"
     '';
-    vendorVersionString = "nix/JBR-${javaVersion}-b${build}${if withJcef then "-jcef" else ""}";
     extraConfigureFlags = [
       "--with-wayland-protocols=${wayland-protocols.out}/share/wayland-protocols"
     ];
