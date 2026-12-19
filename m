From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.12.0 -> 0.13.0
Date: Sat, 19 Dec 2026 00:29:42 +0000
Message-ID: <604461.patch.d2fb697eb8a0@nixpkgs.nixlore.dev>
In-Reply-To: <604461@nixpkgs.nixlore.dev>
References: <604461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604461/commits/d2fb697eb8a00cc2edb53c9f2b1dfcc9297d4b96
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.12.0...0.13.0

Changelog: https://github.com/trufae/parla/releases/tag/0.13.0
---
 pkgs/by-name/pa/parla/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index d46fd6165e9a..0ca6ebd0ed32 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -7,6 +7,7 @@
   lib,
   libadwaita,
   libseccomp,
+  libsecret,
   libzip,
   meson,
   ninja,
@@ -19,9 +20,18 @@
   wrapGAppsHook4,
 }:
 
+let
+  glottie = fetchFromGitHub {
+    owner = "trufae";
+    repo = "glottie";
+    rev = "64c6f9ee2001b0a7b2fdd83fb061c7357b3dc268";
+    hash = "sha256-7OcAhGZoa8/By7KfCbAb7SGpXpH7I0BMlhsrgMwsWI0=";
+    meta.license = lib.licenses.mit;
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.12.0";
+  version = "0.13.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -29,9 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-n4T+roz+vNfY0yP/xBQkmq2M9xJQsYvkFdzkGUoh0Tg=";
+    hash = "sha256-nixN71YYgH7IYnIu0afTOd7anBv9QOLoEnytj8PM5p0=";
   };
 
+  postPatch = ''
+    grep -qF '${glottie.rev}' subprojects/glottie.wrap \
+      || (echo "error: glottie revision does not match glottie.wrap" && exit 1)
+
+    ln -s ${glottie} subprojects/glottie
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -50,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
     libadwaita
     libseccomp
+    libsecret
     libzip
     webkitgtk_6_0
   ]
