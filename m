From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pluginUtils: init at V1.0
Date: Sat, 23 Jul 2016 19:42:21 +0000
Message-ID: <17215.patch.9a4ca362d4dd@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215/commits/9a4ca362d4dd0ac7db87047e530c30fb6221c60a
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pluginUtils/default.nix             | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/audio/pluginUtils/default.nix

diff --git a/pkgs/applications/audio/pluginUtils/default.nix b/pkgs/applications/audio/pluginUtils/default.nix
new file mode 100644
index 000000000000..80334154524c
--- /dev/null
+++ b/pkgs/applications/audio/pluginUtils/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchFromGitHub, faust2jaqt, faust2lv2gui }:
+stdenv.mkDerivation rec {
+  name = "pluginUtils-${version}";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "magnetophon";
+    repo = "pluginUtils";
+    rev = "V${version}";
+    sha256 = "0dv64cy5ip9sw8ppi3xff1y1vzxn212w1ryy5ipb5dq8rzk47djh";
+  };
+
+  buildInputs = [ faust2jaqt faust2lv2gui ];
+
+  buildPhase = ''
+    for f in *.dsp
+      do
+    	  echo "Building lv2 for $f"
+        faust2lv2 -vec -time -gui -t 99999 "$f"
+    	  echo "Building jack standalone for $f"
+        faust2jaqt -vec -time -t 99999 "$f"
+      done
+  '';
+
+  installPhase = ''
+    rm -f *.dsp
+    rm -f *.lib
+    mkdir -p $out/lib/lv2
+    mv *.lv2/ $out/lib/lv2
+    mkdir -p $out/bin
+    cp * $out/bin/
+  '';
+
+  meta = {
+    description = "Some simple utility lv2 plugins";
+    homepage = https://github.com/magnetophon/pluginUtils;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11c15d813577..b4efe2f40b7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13972,6 +13972,8 @@ in
      stdenv = stdenv_32bit;
   };
 
+  pluginUtils = callPackage ../applications/audio/pluginUtils { };
+
   shotcut = qt5.callPackage ../applications/video/shotcut { };
 
   smplayer = qt5.callPackage ../applications/video/smplayer { };
