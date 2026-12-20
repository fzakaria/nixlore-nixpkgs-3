From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zed-editor: cosmetic cleanup
Date: Sun, 20 Dec 2026 08:44:00 +0000
Message-ID: <604983.patch.2256f2032cf3@nixpkgs.nixlore.dev>
In-Reply-To: <604983@nixpkgs.nixlore.dev>
References: <604983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604983/commits/2256f2032cf3ddcccb3b2aeb832d52a49cd1189d
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 43 +++++++++++++++++---------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index ce58d6dd933d..8757b3216ebb 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -119,27 +119,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-qE0c3XmFmE1HZdWqkMZG3AYCSdBaevOcGfd5xtK7lx4=";
   };
 
-  postPatch = ''
+  postPatch =
     # Disable upstream's rustflags overrides to avoid linker issues
-    rm .cargo/config.toml
-
+    ''
+      rm .cargo/config.toml
+    ''
     # Dynamically link WebRTC instead of static
-    substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
-      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
-
+    + ''
+      substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
+        --replace-fail \
+          "cargo:rustc-link-lib=static=webrtc" \
+          "cargo:rustc-link-lib=dylib=webrtc"
+    ''
     # The generate-licenses script wants a specific version of cargo-about eventhough
     # newer versions work just as well.
-    substituteInPlace script/generate-licenses \
-      --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    + ''
+      substituteInPlace script/generate-licenses \
+        --replace-fail \
+          '$CARGO_ABOUT_VERSION' \
+          '${cargo-about.version}'
+    ''
     # Link directly to the runtime output to avoid retaining livekit-libwebrtc.dev in RUNPATH.
     # webrtc-sys expects glib headers to be in the sysroot, so we have to point it in the right direction
-    substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
-      --replace-fail 'webrtc_dir.join("lib")' 'Path::new("${lib.getLib livekit-libwebrtc}/lib")' \
-      --replace-fail 'builder.include(&glib_path);' 'builder.include("${lib.getInclude glib}/include/glib-2.0");' \
-      --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
-  '';
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
+        --replace-fail \
+          'webrtc_dir.join("lib")' \
+          'Path::new("${lib.getLib livekit-libwebrtc}/lib")' \
+        --replace-fail \
+          'builder.include(&glib_path);' \
+          'builder.include("${lib.getInclude glib}/include/glib-2.0");' \
+        --replace-fail \
+          'builder.include(&glib_path_config);' \
+          'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
+    '';
 
   cargoHash = "sha256-hUQpODR8jx4zdh/ThjywGYwnkZ229TNIpuXRwuIRNwU=";
 
