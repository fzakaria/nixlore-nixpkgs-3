From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ioquake3: fix crash on read-only home
Date: Tue, 11 Aug 2026 11:33:18 +0000
Message-ID: <551446.patch.211d63fc125f@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446/commits/211d63fc125f4856ec30cbd8a41d105c77cfe1c7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 .../io/ioquake3/fix-readonly-home-crash.patch     | 15 +++++++++++++++
 pkgs/by-name/io/ioquake3/package.nix              |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch

diff --git a/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch b/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch
new file mode 100644
index 000000000000..f925f9cb6906
--- /dev/null
+++ b/pkgs/by-name/io/ioquake3/fix-readonly-home-crash.patch
@@ -0,0 +1,15 @@
+diff --git a/code/sys/sys_unix.c b/code/sys/sys_unix.c
+index 2ed5f1b0f28..7a3e19156d6 100644
+--- a/code/sys/sys_unix.c
++++ b/code/sys/sys_unix.c
+@@ -431,7 +431,9 @@ static qboolean Sys_ShouldUseLegacyHomePath(void)
+ 			return !Sys_MigrateToXDG( );
+ 
+ 		// Guard against asking again in future
+-		fclose( fopen( migrationRefusedPath, "w" ) );
++		FILE *migrationRefused = fopen( migrationRefusedPath, "w" );
++		if( migrationRefused )
++			fclose( migrationRefused );
+ 	}
+ 
+ 	return qtrue;
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 2c7c5100ddac..66dd27f8367c 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-q30yY4aKriB1rmJ3wnUXzbzf/Ba4aiW0/rtYW4/CCGY=";
   };
 
+  # https://github.com/ioquake/ioq3/pull/898
+  patches = [ ./fix-readonly-home-crash.patch ];
+
   nativeBuildInputs = [
     bc
     cmake
