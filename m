From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] blackshades: drop
Date: Mon, 14 Dec 2026 19:41:03 +0000
Message-ID: <602442.patch.9e8a82be308c@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/9e8a82be308c5a5edbb5a75431743e8c623048e1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackshades/package.nix | 58 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/bl/blackshades/package.nix

diff --git a/pkgs/by-name/bl/blackshades/package.nix b/pkgs/by-name/bl/blackshades/package.nix
deleted file mode 100644
index 7b38f01cfbc5..000000000000
--- a/pkgs/by-name/bl/blackshades/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromSourcehut,
-  glfw,
-  libGL,
-  libGLU,
-  libsndfile,
-  openal,
-  zig_0_14,
-  runCommand,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "blackshades";
-  version = "2.5.2-unstable-2025-03-12";
-
-  src = fetchFromSourcehut {
-    owner = "~cnx";
-    repo = "blackshades";
-    rev = "a2fbe0e08bedbbbb1089dbb8f3e3cb4d76917bd0";
-    fetchSubmodules = true;
-    hash = "sha256-W6ltmWCw7jfiTiNlh60YVF7mz//8s+bgu4F9gy5cDgw=";
-  };
-
-  postConfigure = ''
-    ln -s ${
-      zig_0_14.fetchDeps {
-        inherit (finalAttrs)
-          src
-          pname
-          version
-          ;
-        hash = "sha256-wBIfLeaKtTow2Z7gjEgIFmqcTGWgpRWI+k0t294BslM=";
-      }
-    } $ZIG_GLOBAL_CACHE_DIR/p
-  '';
-
-  nativeBuildInputs = [ zig_0_14 ];
-
-  buildInputs = [
-    glfw
-    libGLU
-    libGL
-    libsndfile
-    openal
-  ];
-
-  meta = {
-    homepage = "https://sr.ht/~cnx/blackshades";
-    description = "Psychic bodyguard FPS";
-    changelog = "https://git.sr.ht/~cnx/blackshades/refs/${finalAttrs.version}";
-    mainProgram = "blackshades";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ McSinyx ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 365ad62b6036..62f59d41cd59 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -451,6 +451,7 @@ mapAliases {
   bkyml = throw "'bkyml' has been removed due to a lack of upstream maintenance"; # Added 2026-06-16
   blackbird = throw "'blackbird' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   blackbox = throw "'blackbox' has been removed since it has been deprecated and archived upstream. Consider using pass instead"; # Added 2026-01-16
+  blackshades = throw "'blackshades' has been removed as it depended on Zig 0.14"; # Added 2026-12-14
   blas-reference = throw "blas-reference has been removed since it has been discontinued as free-standing package. It is now contained within lapack-reference."; # Added 2025-10-21
   blender-hip = throw "blender-hip has been removed in favor of setting `config.rocmSupport = true` or using `pkgsRocm.blender`"; # Added 2026-01-04
   blender-with-packages = throw "blender-with-packages is deprecated in favor of blender.withPackages, e.g. `blender.withPackages(ps: [ ps.foobar ])`"; # Converted to throw 2025-10-26
