From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: switch dependency on mpv to mpv-unwrapped
Date: Thu, 31 Dec 2026 06:52:40 +0000
Message-ID: <609724.patch.e75070754d9a@nixpkgs.nixlore.dev>
In-Reply-To: <609724@nixpkgs.nixlore.dev>
References: <609724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609724/commits/e75070754d9ad8ae5127e553800ebc962cfbfacd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
(cherry picked from commit 33887992e759c0087e64e6fdb84108849a5f5031)
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f7e5562abb1c..38ced4556577 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchPypi,
   gobject-introspection,
-  mpv,
+  mpv-unwrapped,
   wrapGAppsHook3,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -65,7 +65,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--suffix"
     "PATH"
     ":"
-    (lib.makeBinPath [ mpv ])
+    (lib.makeBinPath [ mpv-unwrapped ])
   ];
 
   # needed for pystray to access appindicator using GI
