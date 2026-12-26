From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: 0-unstable-2026-11-04 -> 0-unstable-2026-12-26
Date: Sat, 26 Dec 2026 22:24:28 +0000
Message-ID: <607795.patch.0d88d1225a2c@nixpkgs.nixlore.dev>
In-Reply-To: <607795@nixpkgs.nixlore.dev>
References: <607795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607795/commits/0d88d1225a2c059f7882158ca04aa5f70838b20e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 .../io/ioquake3/fix-readonly-home-crash.patch     | 15 ---------------
 pkgs/by-name/io/ioquake3/package.nix              |  9 +++------
 2 files changed, 3 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch

diff --git a/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch b/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch
deleted file mode 100644
index f925f9cb6906..000000000000
--- a/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/code/sys/sys_unix.c b/code/sys/sys_unix.c
-index 2ed5f1b0f28..7a3e19156d6 100644
---- a/code/sys/sys_unix.c
-+++ b/code/sys/sys_unix.c
-@@ -431,7 +431,9 @@ static qboolean Sys_ShouldUseLegacyHomePath(void)
- 			return !Sys_MigrateToXDG( );
- 
- 		// Guard against asking again in future
--		fclose( fopen( migrationRefusedPath, "w" ) );
-+		FILE *migrationRefused = fopen( migrationRefusedPath, "w" );
-+		if( migrationRefused )
-+			fclose( migrationRefused );
- 	}
- 
- 	return qtrue;
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 66dd27f8367c..f53a6c66fd3d 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ioquake3";
-  version = "0-unstable-2026-11-04";
+  version = "0-unstable-2026-12-26";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -32,13 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ioquake";
     repo = "ioq3";
-    rev = "52088b9eae247d8e321c8dc1fb49a879652854f9";
-    hash = "sha256-q30yY4aKriB1rmJ3wnUXzbzf/Ba4aiW0/rtYW4/CCGY=";
+    rev = "d145e39361b1463814d27476c319438b9e65877e";
+    hash = "sha256-y0DGGgr7R6zOhGQNZxnphqygOSfVKtlmvM4J0ErS4AE=";
   };
 
-  # https://github.com/ioquake/ioq3/pull/898
-  patches = [ ./fix-readonly-home-crash.patch ];
-
   nativeBuildInputs = [
     bc
     cmake
