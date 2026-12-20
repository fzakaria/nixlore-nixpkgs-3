From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zed-editor: avoid pulling livekit-libwebrtc.dev into the runtime closure
Date: Sun, 20 Dec 2026 08:43:59 +0000
Message-ID: <604983.patch.dd6e1df1ac85@nixpkgs.nixlore.dev>
In-Reply-To: <604983@nixpkgs.nixlore.dev>
References: <604983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604983/commits/dd6e1df1ac85314de84988681a0b8c035e70e888
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220084359.SLT-n5wwKgsDjhSQdB259hd6FKU631UYqMbiJGrsD04@z>

---
 pkgs/by-name/ze/zed-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 6a7303b88dbb..ce58d6dd933d 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -133,8 +133,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Link directly to the runtime output to avoid retaining livekit-libwebrtc.dev in RUNPATH.
     # webrtc-sys expects glib headers to be in the sysroot, so we have to point it in the right direction
     substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
+      --replace-fail 'webrtc_dir.join("lib")' 'Path::new("${lib.getLib livekit-libwebrtc}/lib")' \
       --replace-fail 'builder.include(&glib_path);' 'builder.include("${lib.getInclude glib}/include/glib-2.0");' \
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
