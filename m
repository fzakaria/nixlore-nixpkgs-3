From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] skia-aseprite: fix build with Clang 22 and newer
Date: Fri, 18 Dec 2026 19:09:40 +0000
Message-ID: <604357.patch.81529f54d2c4@nixpkgs.nixlore.dev>
In-Reply-To: <604357@nixpkgs.nixlore.dev>
References: <604357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604357/commits/81529f54d2c44be79f5cb9314ada4731595402bf
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (GPT-6.3-Astra)
---
 pkgs/by-name/sk/skia-aseprite/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
index cbbfa07c8949..14dba91fc64e 100644
--- a/pkgs/by-name/sk/skia-aseprite/package.nix
+++ b/pkgs/by-name/sk/skia-aseprite/package.nix
@@ -5,6 +5,7 @@
   cctools,
   fetchFromGitHub,
   fetchgit,
+  fetchpatch,
   fontconfig,
   gn,
   harfbuzzFull,
@@ -48,6 +49,17 @@ clangStdenv.mkDerivation (finalAttrs: {
     cctools.libtool
   ];
 
+  # Clang 22 removed __builtin_ia32_vcvtph2ps256.
+  # Fixed upstream. Remove this patch when updating to m151.
+  patches = lib.optional clangStdenv.hostPlatform.isx86 (fetchpatch {
+    name = "skcms-clang-22.patch";
+    url = "https://skia.googlesource.com/skcms/+/135488419331644e59091ecc73e682299d3937a4%5E%21/?format=TEXT";
+    decode = "base64 -d";
+    stripLen = 1;
+    extraPrefix = "modules/skcms/";
+    hash = "sha256-926sDfvk8Yua63vdF53njzVqhB27o+D8vSuEDLjEWRw=";
+  });
+
   # GCC 15 no longer includes <cstdint> transitively.
   postPatch = ''
     substituteInPlace src/sksl/transform/SkSLTransform.h \
