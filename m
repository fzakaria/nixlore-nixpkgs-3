From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] retroarch: don't rebuild cores on retroarch-bare updates
Date: Mon, 28 Dec 2026 00:55:21 +0000
Message-ID: <608285.patch.a97e05f3b9ef@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/a97e05f3b9efa2aad6a845180e8e3812b7c9b8da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/re/retroarch-bare/wrapper.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index b430db0ccf71..c1a65bee3976 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -10,6 +10,9 @@
 }:
 
 let
+  # The core launchers are of no use here, and they would make the cores
+  # rebuild with every retroarch-bare update
+  coresWithoutLauncher = map (c: c.overrideAttrs { includeRetroArch = false; }) cores;
   # All cores should be located in the same path after symlinkJoin,
   # but let's be safe here
   coresPath = lib.lists.unique (map (c: c.libretroCore) cores);
@@ -30,7 +33,7 @@ symlinkJoin {
   pname = "retroarch-with-cores";
   version = lib.getVersion retroarch-bare;
 
-  paths = [ retroarch-bare ] ++ cores;
+  paths = [ retroarch-bare ] ++ coresWithoutLauncher;
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -41,9 +44,6 @@ symlinkJoin {
   };
 
   postBuild = ''
-    # remove core specific binaries
-    find $out/bin -name 'retroarch-*' -type l -delete
-
     # Unlike -L <directory>, appended settings survive configuration reloads
     # when closing content or unloading core/game overrides.
     mkdir -p $out/share/retroarch
