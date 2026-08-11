From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ioquake3: fix crash on read-only home paths
Date: Tue, 11 Aug 2026 11:33:21 +0000
Message-ID: <551446.patch.1f5245bc8b3e@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446/commits/1f5245bc8b3ef885e6705834ffc7f84ff12a45b1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid prompting for XDG migration when the legacy home directory is not writable, and guard fclose against a failed fopen. This fixes a segfault when running the dedicated server with its home in the read-only Nix store.
---
 .../io/ioquake3/fix-readonly-home-crash.patch | 30 +++++++++++++++++++
 pkgs/by-name/io/ioquake3/package.nix          |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch

diff --git a/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch b/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch
new file mode 100644
index 000000000000..1eccc9f3ce8d
--- /dev/null
+++ b/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch
@@ -0,0 +1,30 @@
+diff --git a/code/sys/sys_unix.c b/code/sys/sys_unix.c
+--- a/code/sys/sys_unix.c
++++ b/code/sys/sys_unix.c
+@@ -410,6 +410,13 @@
+ 	Com_sprintf( migrationRefusedPath, sizeof( migrationRefusedPath ),
+ 		"%s/.xdgMigrationRefused", legacyHomePath );
+ 
++	// If the legacy home path is not writable, don't prompt for migration
++	// since the refusal marker cannot be written either.
++	if( access( legacyHomePath, W_OK ) != 0 )
++	{
++		return qtrue;
++	}
++
+ 	// If the user hasn't already refused, ask if they want to migrate
+ 	if( access( migrationRefusedPath, F_OK ) != 0 )
+ 	{
+@@ -431,7 +438,11 @@
+ 			return !Sys_MigrateToXDG( );
+ 
+ 		// Guard against asking again in future
+-		fclose( fopen( migrationRefusedPath, "w" ) );
++		FILE *refused = fopen( migrationRefusedPath, "w" );
++		if( refused != NULL )
++		{
++			fclose( refused );
++		}
+ 	}
+ 
+ 	return qtrue;
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 2c7c5100ddac..9511299470bd 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-q30yY4aKriB1rmJ3wnUXzbzf/Ba4aiW0/rtYW4/CCGY=";
   };
 
+  patches = [ ./fix-readonly-home-crash.patch ];
+
   nativeBuildInputs = [
     bc
     cmake
