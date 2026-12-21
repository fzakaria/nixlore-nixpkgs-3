From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] fswatch: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:10 +0000
Message-ID: <605490.patch.369da16c3620@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/369da16c3620a3ad8be483aa37f44810d5d2ce66
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fs/fswatch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fswatch/package.nix b/pkgs/by-name/fs/fswatch/package.nix
index 02da4ca135d5..5a2a0ecafe92 100644
--- a/pkgs/by-name/fs/fswatch/package.nix
+++ b/pkgs/by-name/fs/fswatch/package.nix
@@ -21,14 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-vzTegBbAgwscFuHbMKlXOmw6PuDRGeJiUciFxF55pKE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
+    texinfo # makeinfo
   ];
   buildInputs = [
     gettext
     libtool
-    texinfo
   ];
 
   enableParallelBuilding = true;
