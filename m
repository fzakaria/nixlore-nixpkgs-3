From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] airstrike: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:05 +0000
Message-ID: <605490.patch.fc2f8bf7b8b4@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/fc2f8bf7b8b41e20aeabdcf7c63dad0590050f74
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ai/airstrike/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ai/airstrike/package.nix b/pkgs/by-name/ai/airstrike/package.nix
index 13e01a21e526..7f596b9fc995 100644
--- a/pkgs/by-name/ai/airstrike/package.nix
+++ b/pkgs/by-name/ai/airstrike/package.nix
@@ -16,6 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1h6rv2zcp84ycmd0kv1pbpqjgwx57dw42x7878d2c2vnpi5jn8qi";
   };
 
+  # Host sdl-config, which is not on PATH with strictDeps
+  postPatch = ''
+    substituteInPlace src/Makefile \
+      --replace-fail "sdl-config" "${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
     SDL
