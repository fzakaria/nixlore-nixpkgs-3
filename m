From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] powermanga: fix the config directory name
Date: Sat, 05 Dec 2026 12:19:03 +0000
Message-ID: <597910.patch.9f66b9849abe@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/9f66b9849abe1045db824f550e96c5ea135714ef
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../po/powermanga/config-dir-size.patch       | 55 +++++++++++++++++++
 pkgs/by-name/po/powermanga/package.nix        |  5 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/po/powermanga/config-dir-size.patch

diff --git a/pkgs/by-name/po/powermanga/config-dir-size.patch b/pkgs/by-name/po/powermanga/config-dir-size.patch
new file mode 100644
index 000000000000..e6b2f2e1dd18
--- /dev/null
+++ b/pkgs/by-name/po/powermanga/config-dir-size.patch
@@ -0,0 +1,55 @@
+From c91948ce80b5e3e875f33200d2ebdef0645e35bf Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 21 Dec 2026 09:36:17 -0300
+Subject: [PATCH] fix the config directory name
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ src/config_file.c | 8 +++++---
+ 1 file changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/src/config_file.c b/src/config_file.c
+index a099f7a..97b9197 100644
+--- a/src/config_file.c
++++ b/src/config_file.c
+@@ -38,6 +38,7 @@ config_file *power_conf = NULL;
+ static const char *lang_to_text[MAX_OF_LANGUAGES] = { "en", "fr", "it" };
+ 
+ static char *config_dir = NULL;
++static Uint32 config_dir_size = 0;
+ static char config_filename[] = CONFIG_DIR_NAME;
+ static char config_file_name[] = CONFIG_FILE_NAME;
+ static char *configname = NULL;
+@@ -142,6 +143,7 @@ configfile_check_dir (void)
+         }
+ #endif
+       config_dir = memory_allocation (length);
++      config_dir_size = length;
+       if (config_dir == NULL)
+         {
+           LOG_ERR ("not enough memory to allocate %i bytes!", length);
+@@ -149,18 +151,18 @@ configfile_check_dir (void)
+         }
+     }
+ #ifdef _WIN32
+-  _snprintf (config_dir, strlen (config_dir) - 1, "./%s", config_filename);
++  _snprintf (config_dir, config_dir_size, "./%s", config_filename);
+   /* create directory if not exist */
+   create_dir (config_dir);
+ #else
+   if (getenv ("XDG_CONFIG_HOME") != NULL)
+     {
+-      snprintf (config_dir, strlen (config_dir) - 1, "%s/%s",
++      snprintf (config_dir, config_dir_size, "%s/%s",
+                 getenv ("XDG_CONFIG_HOME"), config_filename);
+     }
+   else
+     {
+-      snprintf (config_dir, strlen (config_dir) - 1, "%s/.config/%s",
++      snprintf (config_dir, config_dir_size, "%s/.config/%s",
+                 (getenv ("HOME") ? getenv ("HOME") : "."), config_filename);
+     }
+   /* test and create .tlkgames */
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 547a570d6c48..109d1a37acb2 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MKm+vzoZHS8Iu2bFxBHFUtRlFlXJJQli4gFI3ugpJh0=";
   };
 
+  patches = [
+    # https://github.com/brunonymous/Powermanga/pull/5
+    ./config-dir-size.patch
+  ];
+
   # upstream's FindSDL2 splits "-framework Cocoa", so CMake links -lCocoa
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/sdl2/FindSDL2.cmake \
