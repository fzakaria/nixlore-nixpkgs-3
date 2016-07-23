From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lowShelfComp init at 0.5.1
Date: Sat, 23 Jul 2016 19:42:22 +0000
Message-ID: <17215.patch.16b4e3af654e@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215/commits/16b4e3af654ef47ec08b6d0e0942b32b836cdfe3
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/lowShelfComp/default.nix            | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/audio/lowShelfComp/default.nix

diff --git a/pkgs/applications/audio/lowShelfComp/default.nix b/pkgs/applications/audio/lowShelfComp/default.nix
new file mode 100644
index 000000000000..f50edff0c069
--- /dev/null
+++ b/pkgs/applications/audio/lowShelfComp/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, faust2jaqt, faust2lv2gui }:
+stdenv.mkDerivation rec {
+  name = "lowShelfComp-${version}";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "magnetophon";
+    repo = "lowShelfComp";
+    rev = "V${version}";
+    sha256 = "0ip1rbvi91psvxvw49d90ljvhbh0b0lsjlpn0shp6w6if8izrlgv";
+  };
+
+  buildInputs = [ faust2jaqt faust2lv2gui ];
+
+  buildPhase = ''
+    faust2jaqt -vec -time -t 99999 lowShelfComp.dsp
+    faust2lv2 -vec -time -gui -t 99999 lowShelfComp.dsp
+    faust2jaqt -vec -time -t 99999 lowShelfCompMono.dsp
+    faust2lv2 -vec -time -gui -t 99999 lowShelfCompMono.dsp
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp lowShelfComp $out/bin/
+    cp lowShelfCompMono $out/bin/
+    mkdir -p $out/lib/lv2
+    cp -r lowShelfComp.lv2/ $out/lib/lv2
+    cp -r lowShelfCompMono.lv2/ $out/lib/lv2
+  '';
+
+  meta = {
+    description = "A multiband compressor made from shelving filters.";
+    homepage = https://github.com/magnetophon/lowShelfComp;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4efe2f40b7c..29fe48c4d66a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13693,6 +13693,8 @@ in
 
   lmms = callPackage ../applications/audio/lmms { };
 
+  lowShelfComp = callPackage ../applications/audio/lowShelfComp { };
+
   loxodo = callPackage ../applications/misc/loxodo { };
 
   lrzsz = callPackage ../tools/misc/lrzsz { };
