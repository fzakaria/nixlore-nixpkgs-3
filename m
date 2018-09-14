From: "haslersn" <haslersn@fius.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mkspiffs: init at 0.2.3
Date: Fri, 14 Sep 2018 21:11:44 +0000
Message-ID: <46674.patch.afc683cdf78b@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674/commits/afc683cdf78bc3e8a1f77ad7f7dc46d63d23ce6a
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mkspiffs/default.nix | 33 +++++++++++++++++++++
 pkgs/tools/filesystems/mkspiffs/presets.nix | 24 +++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 +++
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/filesystems/mkspiffs/default.nix
 create mode 100644 pkgs/tools/filesystems/mkspiffs/presets.nix

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
new file mode 100644
index 000000000000..4e7dc45090d0
--- /dev/null
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, git
+, extraBuildFlags ? ""
+, buildConfigName ? "generic" }:
+
+# We can build mkspiffs with custom CPPFLAGS by passing them in extraBuidFlags.
+# The upstream has several named presets for CPPFLAGS whose names will be passed in buildConfigName.
+
+stdenv.mkDerivation rec {
+  name = "mkspiffs-${version}";
+  version = "0.2.3";
+
+  src = fetchgit {
+    url = "https://github.com/igrr/mkspiffs";
+    rev = version;
+    deepClone = true;
+    sha256 = "0lgw8iyz57qc2l9nvn054cpsl3piik4n63gw7bp7rpci03xazi9j";
+  };
+
+  nativeBuildInputs = [ git ];
+  installPhase = ''
+    make clean
+    make dist CPPFLAGS="${extraBuildFlags}" BUILD_CONFIG_NAME="-${buildConfigName}"
+    mkdir -p $out/bin
+    cp mkspiffs $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tool to build and unpack SPIFFS images";
+    license = licenses.mit;
+    homepage = https://github.com/igrr/mkspiffs;
+    maintainers = with maintainers; [ haslersn ];
+  };
+}
diff --git a/pkgs/tools/filesystems/mkspiffs/presets.nix b/pkgs/tools/filesystems/mkspiffs/presets.nix
new file mode 100644
index 000000000000..ff9a010eb199
--- /dev/null
+++ b/pkgs/tools/filesystems/mkspiffs/presets.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, git }:
+
+let
+  buildMkspiffs = overrides : import ./default.nix (
+    { inherit stdenv fetchgit git; } // overrides
+  );
+in
+
+rec {
+  arduino-esp32 = buildMkspiffs {
+    extraBuildFlags = "-DSPIFFS_OBJ_META_LEN=4";
+    buildConfigName = "arduino-esp32";
+  };
+
+  esp-idf = buildMkspiffs {
+    extraBuildFlags = "-DSPIFFS_OBJ_META_LEN=4";
+    buildConfigName = "esp-idf";
+  };
+
+  arduino-esp8266 = buildMkspiffs {
+    extraBuildFlags = "-DSPIFFS_USE_MAGIC_LENGTH=0 -DSPIFFS_ALIGNED_OBJECT_INDEX_TABLES=1";
+    buildConfigName = "arduino-esp8266";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e29c2db3577c..fc43e6be0d47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1447,6 +1447,10 @@ with pkgs;
 
   metabase = callPackage ../servers/metabase { };
 
+  mkspiffs = callPackage ../tools/filesystems/mkspiffs { };
+
+  mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
+
   monetdb = callPackage ../servers/sql/monetdb { };
 
   mp3blaster = callPackage ../applications/audio/mp3blaster { };
