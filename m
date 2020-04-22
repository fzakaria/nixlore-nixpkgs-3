From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbry: init at 0.44.0
Date: Wed, 22 Apr 2020 12:40:18 +0000
Message-ID: <85769.patch.ced2b285a5be@nixpkgs.nixlore.dev>
In-Reply-To: <85769@nixpkgs.nixlore.dev>
References: <85769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85769/commits/ced2b285a5bebe6032efb7524358d16515df647b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 41 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/video/lbry/default.nix

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
new file mode 100644
index 000000000000..6efd05861c05
--- /dev/null
+++ b/pkgs/applications/video/lbry/default.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, dpkg
+, fetchurl
+, atomEnv
+, autoPatchelfHook
+, libpulseaudio
+, makeWrapper
+, pulseaudio
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lbry";
+  version = "0.44.0";
+  
+  src = fetchurl {
+    url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.deb";
+    sha256 = "0v3w6qi3lyalyaz9n8dpssgjkxjlwn30f7gc4b8fh8cpdkgdk6dp";
+  };
+  
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+    wrapGAppsHook
+  ];
+
+  buildInputs = atomEnv.packages ++ [ libpulseaudio ];
+  
+  unpackPhase = ''
+    dpkg -x $src /build
+  '';
+  
+  installPhase = ''
+    mkdir -p $out/bin
+    mv usr/share $out/share
+    mv opt/LBRY $out/LBRY
+    makeWrapper $out/LBRY/lbry $out/bin/lbry \
+      --prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib:${pulseaudio}/lib
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0562f885708..8f6a026e669d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20379,6 +20379,8 @@ in
 
   liferea = callPackage ../applications/networking/newsreaders/liferea { };
 
+  lbry = callPackage ../applications/video/lbry { };
+
   lightworks = callPackage ../applications/video/lightworks {
     portaudio = portaudio2014;
   };
