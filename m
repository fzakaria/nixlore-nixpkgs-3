From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gcal: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:23 +0000
Message-ID: <605494.patch.b8640c1093af@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/b8640c1093af0cfba34c5baed8794defa738aaef
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gc/gcal/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcal/package.nix b/pkgs/by-name/gc/gcal/package.nix
index 948806db441e..318ff04d8e1c 100644
--- a/pkgs/by-name/gc/gcal/package.nix
+++ b/pkgs/by-name/gc/gcal/package.nix
@@ -31,11 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ ncurses ] ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    ncurses
+    check # Required by configure, not only by the tests
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
 
   nativeBuildInputs = [
     pkg-config
-    check
   ];
 
   doCheck = true;
