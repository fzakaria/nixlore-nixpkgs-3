From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Apply suggestion from @connor-grady
Date: Fri, 18 Dec 2026 02:32:58 +0000
Message-ID: <604033.patch.21f00e1c7865@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/21f00e1c786534ce2b97a998150c1023ef43e13a
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218023258.Fi5nDgSLOaH5C32iBOkc4DRoZfOo6L5jsHYx_65IBkU@z>

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index 62a4f13d6976..b8e99b84020a 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -26,13 +26,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ./darwin-posix-config.patch
   ];
 
-  nativeBuildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      wrapGAppsHook3
-    ]
-    ++ [
-      gobject-introspection
-    ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
 
   build-system = with python3Packages; [ setuptools ];
 
