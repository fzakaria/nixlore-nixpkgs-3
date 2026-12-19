From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvAdapters.makeStaticBinaries: prefer static dependencies in Meson
Date: Sat, 19 Dec 2026 05:50:04 +0000
Message-ID: <604530.patch.5d0b18d156dc@nixpkgs.nixlore.dev>
In-Reply-To: <604530@nixpkgs.nixlore.dev>
References: <604530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604530/commits/5d0b18d156dc8f6b5cdb6d9be9b8ad3c334da632
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/stdenv/adapters.nix     |  4 ++++
 pkgs/test/stdenv/default.nix | 31 +++++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index a6cef3632917..6fed0a50d929 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -125,6 +125,10 @@ rec {
                   "--disable-shared" # brrr...
                 ];
                 cmakeFlags = (args.cmakeFlags or [ ]) ++ [ "-DCMAKE_SKIP_INSTALL_RPATH=On" ];
+                # Otherwise Meson can pass an absolute path to a shared library even with -static.
+                mesonFlags =
+                  lib.optional stdenv.hostPlatform.hasSharedLibraries "-Dprefer_static=true"
+                  ++ (args.mesonFlags or [ ]);
               }
             )
         );
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index a9d7d338c209..5ca3c7d88c3b 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -674,3 +674,34 @@ in
       };
   };
 }
+// lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.hasSharedLibraries) {
+  make-static-binaries-meson = (pkgs.stdenvAdapters.makeStaticBinaries stdenv).mkDerivation {
+    name = "make-static-binaries-meson";
+    __structuredAttrs = true;
+    strictDeps = true;
+    dontUnpack = true;
+
+    nativeBuildInputs = with pkgs; [
+      meson
+      ninja
+      pkg-config
+    ];
+    buildInputs = [
+      pkgs.zlib
+      pkgs.zlib.static
+    ];
+
+    preConfigure = ''
+      cat > meson.build <<'EOF'
+      project('probe', 'c')
+      executable('probe', 'main.c', dependencies: dependency('zlib'), install: true)
+      EOF
+      cat > main.c <<'EOF'
+      #include <zlib.h>
+      int main(void) { return zlibVersion()[0] == 0; }
+      EOF
+    '';
+
+    disallowedReferences = [ (lib.getLib pkgs.zlib) ];
+  };
+}
