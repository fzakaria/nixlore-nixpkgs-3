From: =?utf-8?q?Juho_=C3=96stman?= <juho.ostman@kapsi.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] android-backup-extractor: init at git-2015-06-12
Date: Fri, 16 Oct 2015 20:05:55 +0000
Message-ID: <10424.patch.be7fce594bb8@nixpkgs.nixlore.dev>
In-Reply-To: <10424@nixpkgs.nixlore.dev>
References: <10424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10424/commits/be7fce594bb8c91406ad600f0cf4d6d72a2c25cb
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../android-backup-extractor/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/backup/android-backup-extractor/default.nix

diff --git a/pkgs/tools/backup/android-backup-extractor/default.nix b/pkgs/tools/backup/android-backup-extractor/default.nix
new file mode 100644
index 000000000000..2ea482643996
--- /dev/null
+++ b/pkgs/tools/backup/android-backup-extractor/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchgit, makeWrapper, ant, jdk, bcprov } :
+stdenv.mkDerivation {
+  name = "android-backup-extractor-git-2015-06-12";
+  src = fetchgit {
+    url = "https://github.com/nelenkov/android-backup-extractor.git";
+    rev = "434afd12e8b59aa335888352c1ab5756c7778061";
+    sha256 = "a6da00c8fcc5a4ff0a4498fe03c67f8b18b1755546061969adc58ba168f38eb9";
+  };
+  nativeBuildInputs = [ ant jdk makeWrapper ];
+  buildPhase = "
+    # build.xml expects this name for the bcprov library
+    ln -s ${bcprov}/share/java/*.jar lib/bcprov-jdk15on-150.jar
+    ant
+  ";
+  installPhase = ''
+    mkdir -p $out/bin $out/lib/android-backup-extractor
+    cp abe.jar $out/lib/android-backup-extractor
+    makeWrapper ${jdk.jre}/bin/java $out/bin/abe --add-flags "-cp $out/lib/android-backup-extractor/abe.jar org.nick.abe.Main"
+  '';
+  meta = {
+    description = "Utility to extract and repack Android backups created with adb backup";
+    homepage = "https://github.com/nelenkov/android-backup-extractor";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 903d9809ffa4..bf8cff7f3dbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -478,6 +478,8 @@ let
 
   abduco = callPackage ../tools/misc/abduco { };
 
+  android-backup-extractor = callPackage ../tools/backup/android-backup-extractor { };
+
   acct = callPackage ../tools/system/acct { };
 
   acoustidFingerprinter = callPackage ../tools/audio/acoustid-fingerprinter {
