From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pulseaudio-module-xrdp: init at 0.4
Date: Wed, 01 Apr 2020 05:50:57 +0000
Message-ID: <83928.patch.9e4a2b6d6c96@nixpkgs.nixlore.dev>
In-Reply-To: <83928@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928/commits/9e4a2b6d6c9649fafac03b4370d48c2789e6e016
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pulseaudio-module-xrdp/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/audio/pulseaudio-module-xrdp/default.nix

diff --git a/pkgs/applications/audio/pulseaudio-module-xrdp/default.nix b/pkgs/applications/audio/pulseaudio-module-xrdp/default.nix
new file mode 100644
index 000000000000..fcaa24d15276
--- /dev/null
+++ b/pkgs/applications/audio/pulseaudio-module-xrdp/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, runCommand, fetchFromGitHub
+, pkgconfig, autoconf, automake, libtool
+, pulseaudio }:
+
+let
+  # extract config.h and src directories from pulseaudio
+  pulseaudio' = pulseaudio.overrideDerivation (p: {
+    outputs = ["out"];
+    phases = ["unpackPhase" "configurePhase" "installPhase"];
+
+    installPhase = ''
+      mkdir -p $out
+      cp config.h $out
+      cp -r src $out
+    '';
+  });
+
+in stdenv.mkDerivation rec {
+  pname = "pulseaudio-module-xrdp";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "neutrinolabs";
+    repo = "pulseaudio-module-xrdp";
+    rev = "v${version}";
+    sha256 = "0855bp93n9wshpsyb112qr3bf496xxrkshf6cdlaizj7lknpbcbb";
+  };
+
+  PULSE_DIR = pulseaudio';
+
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  configureFlags = [
+    "--with-module-dir=$(out)/lib/pulse-${pulseaudio.version}/modules"
+  ];
+
+  nativeBuildInputs = [
+    pkgconfig autoconf automake libtool
+  ];
+
+  buildInputs = [
+    pulseaudio
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/neutrinolabs/pulseaudio-module-xrdp;
+    description = "Xrdp sink / source pulseaudio modules";
+    platforms = platforms.linux;
+    license = with licenses; [ asl20 lgpl2Plus ];
+    maintainers = with maintainers; [ offline ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71d832dcd6ff..f95ea4d789c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16457,6 +16457,11 @@ in
     pulseaudio = pulseaudioFull;
   };
 
+  pulseaudio-module-xrdp = callPackage ../applications/audio/pulseaudio-module-xrdp {
+    # pulseaudio-modules-xrdp is most likely to be used with pulseaudioFull
+    pulseaudio = pulseaudioFull;
+  };
+
   bluez = bluez5;
 
   inherit (python3Packages) bedup;
