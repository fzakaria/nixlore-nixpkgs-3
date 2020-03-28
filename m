From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wolf-spectrum: init at 1.0.0
Date: Sat, 28 Mar 2020 09:23:44 +0000
Message-ID: <83579.patch.4f36b6040854@nixpkgs.nixlore.dev>
In-Reply-To: <83579@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579/commits/4f36b60408546768f03ee17de151c90117b80aeb
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../audio/wolf-spectrum/default.nix           | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/audio/wolf-spectrum/default.nix

diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
new file mode 100644
index 000000000000..f5a1fa21af2d
--- /dev/null
+++ b/pkgs/applications/audio/wolf-spectrum/default.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, libjack2
+, lv2
+, xorg
+, liblo
+, libGL
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wolf-spectrum";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pdesaulniers";
+    repo = "wolf-spectrum";
+    rev = "v${version}";
+    sha256 = "17db1jlj7vb1xyvkdhhrsvdbwb7jqw6i4168cdvlj3yvn2ra8gpm";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libjack2 lv2 xorg.libX11 liblo libGL xorg.libXcursor ];
+
+  makeFlags = [
+    "BUILD_LV2=true"
+    "BUILD_DSSI=false"
+    "BUILD_VST2=true"
+    "BUILD_JACK=true"
+  ];
+
+  patchPhase = ''
+    patchShebangs ./dpf/utils/generate-ttl.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/lv2
+    #mkdir -p $out/lib/dssi
+    mkdir -p $out/lib/vst
+    mkdir -p $out/bin/
+    cp -r bin/wolf-spectrum.lv2    $out/lib/lv2/
+    #cp -r bin/wolf-spectrum-dssi*  $out/lib/dssi/
+    cp -r bin/wolf-spectrum-vst.so $out/lib/vst/
+    cp -r bin/wolf-spectrum        $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/pdesaulniers/wolf-spectrum";
+    description = "Real-time 2D spectrogram plugin (LV2, VST and Jack)";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.matthiasbeyer ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49cde2e6bb..b87c4c3074f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3818,6 +3818,8 @@ in
 
   wob = callPackage ../tools/misc/wob { };
 
+  wolf-spectrum = callPackage ../applications/audio/wolf-spectrum { };
+
   wtype = callPackage ../tools/wayland/wtype { };
 
   wrangler = callPackage ../development/tools/wrangler { };
