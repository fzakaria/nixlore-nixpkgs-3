From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] intiface: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:32 +0000
Message-ID: <593662.patch.e1256b0f1b5a@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/e1256b0f1b5a86c3ffd6886c8053ce30ef700765
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144132.gZrWFedpp4oJyhCpoLMWsw4vW-0Eh1xui-7leMLvJcU@z>

---
 pkgs/by-name/in/intiface-central/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index a8f6436ace13..3ad6d78cd18a 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -154,7 +154,11 @@ flutter347.buildFlutterApplication {
   '';
 
   # without this, only the splash screen will be shown
-  extraWrapProgramArgs = "--set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR $out/app/intiface-central/lib";
+  extraWrapProgramArgs = [
+    "--set"
+    "FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR"
+    "$out/app/intiface-central/lib"
+  ];
 
   postInstall = ''
     install -Dm644 $out/app/intiface-central/data/flutter_assets/assets/icons/intiface_central_icon.png $out/share/icons/hicolor/512x512/apps/intiface-central.png
