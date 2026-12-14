From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] glsl_analyzer: drop
Date: Mon, 14 Dec 2026 19:41:06 +0000
Message-ID: <602442.patch.bd46cf145fd9@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/bd46cf145fd937ceeff1e8c0ee7e15b239944b8a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glsl_analyzer/package.nix | 39 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glsl_analyzer/package.nix

diff --git a/pkgs/by-name/gl/glsl_analyzer/package.nix b/pkgs/by-name/gl/glsl_analyzer/package.nix
deleted file mode 100644
index 86d6f4d25a5b..000000000000
--- a/pkgs/by-name/gl/glsl_analyzer/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  zig_0_14,
-}:
-let
-  zig = zig_0_14;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glsl_analyzer";
-  version = "1.7.1";
-
-  src = fetchFromGitHub {
-    owner = "nolanderc";
-    repo = "glsl_analyzer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-429S4iTkXQ64Fd153Xr7Z7eKbqKe0gI9yAvMPNV2/dE=";
-  };
-
-  nativeBuildInputs = [
-    zig
-  ];
-
-  postPatch = ''
-    substituteInPlace build.zig \
-      --replace-fail 'b.run(&.{ "git", "describe", "--tags", "--always" })' '"${finalAttrs.src.rev}"'
-  '';
-
-  meta = {
-    description = "Language server for GLSL (OpenGL Shading Language)";
-    changelog = "https://github.com/nolanderc/glsl_analyzer/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/nolanderc/glsl_analyzer";
-    mainProgram = "glsl_analyzer";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ wr7 ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cd839ae28f1e..7b2c86fe088a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1120,6 +1120,7 @@ mapAliases {
   glibmm = throw "'glibmm' attribute has been removed from nixpkgs. Use a 'glibmm_*' attribute with an explicit ABI version instead."; # Added 2026-09-04
   globalprotect-openconnect = throw "'globalprotect-openconnect' was removed because it was unmaintained in Nixpkgs and needed upgrading to the Tauri rewrite, as the old version depends on the removed Qt 5 WebEngine"; # Added 2026-04-26
   glom = throw "'glom' has been removed as it was archived upstream and depended on libsoup 2.4"; # Added 2026-06-07
+  glsl_analyzer = throw "'glsl_analyzer' has been removed as it depended on Zig 0.14"; # Added 2026-12-14
   glxinfo = throw "'glxinfo' has been renamed to/replaced by 'mesa-demos'"; # Converted to throw 2025-10-27
   gmnisrv = throw "'gmnisrv' has been removed due to lack of maintenance upstream"; # Added 2025-06-07
   gmu = throw "'gmu' has been removed as it was broken and unmaintained in Nixpkgs"; # Added 2026-04-04
