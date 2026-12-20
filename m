From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: fix python and script paths
Date: Sun, 20 Dec 2026 13:37:44 +0000
Message-ID: <605065.patch.59542372ff69@nixpkgs.nixlore.dev>
In-Reply-To: <605065@nixpkgs.nixlore.dev>
References: <605065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605065/commits/59542372ff691ae686b2b0b5b7b3e1e558c9de6e
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds two patches. One is addressing two problems with python:
First, during first start of siril a venv is created that refers to a
python executable in the nix store, when this becomes outdated the venv
no longer works. Now the venv is recreated in this case.
The second problem is that numpy and other binary packages when
installed via pip in this venv do not properly work, by using
`--system-site-packages` during venv creation and allowing extra python
packages to be added to the python package passed to siril, these
scripts now work.
The second patch addresses the problem of the script path. On first
startup when creating the config in the user directory the script path
includes the store path of the currently running siril. But this is
never updated when the store path changes so the scripts are no longer
found when the original store path no longer exists and also reference
possibly outdated scripts. The patch automatically updates the nix store
path to the currently running siril on startup.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/si/siril/package.nix             |  30 +++-
 .../siril/refresh-bundled-scripts-path.patch  |  34 ++++
 .../si/siril/use-system-site-packages.patch   | 145 ++++++++++++++++++
 3 files changed, 207 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/si/siril/refresh-bundled-scripts-path.patch
 create mode 100644 pkgs/by-name/si/siril/use-system-site-packages.patch

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 32db93c98709..0b13068a5259 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -36,8 +36,24 @@
   yyjson,
   versionCheckHook,
   nix-update-script,
+  # Additional Python packages to make available to Siril's runtime virtual
+  # environment. Override with e.g.
+  # `siril.override { extraPythonPackages = ps: [ ps.onnxruntime ps.torch ]; }`.
+  extraPythonPackages ? (_: [ ]),
 }:
 
+let
+  python = python3.withPackages (
+    ps:
+    (with ps; [
+      numpy
+      packaging
+      pyqt6
+      requests
+    ])
+    ++ extraPythonPackages ps
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
   version = "1.4.6";
@@ -49,6 +65,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LzApdTZTCGdsrWyiev9P1mR3fWN5D0jLI0jOeIX/fp4=";
   };
 
+  patches = [
+    # Refresh the bundled scripts path stored in the config file, as it
+    # contains an absolute store path that changes on every update.
+    ./refresh-bundled-scripts-path.patch
+    # Create the Python venv with --system-site-packages so it can reuse the
+    # interpreter's own numpy and other prebuilt binary modules, and rebuild
+    # it when the selected interpreter (or its store path) changes.
+    ./use-system-site-packages.patch
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -86,13 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
     yyjson
   ];
 
-  propagatedBuildInputs = [ python3 ];
+  propagatedBuildInputs = [ python ];
 
   # Necessary because project uses default build dir for flatpaks/snaps
   mesonBuildDir = "nixbld";
 
   preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ python3 ]})
+    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ python ]})
   '';
 
   nativeInstallCheckInputs = [
diff --git a/pkgs/by-name/si/siril/refresh-bundled-scripts-path.patch b/pkgs/by-name/si/siril/refresh-bundled-scripts-path.patch
new file mode 100644
index 000000000000..31534d662a13
--- /dev/null
+++ b/pkgs/by-name/si/siril/refresh-bundled-scripts-path.patch
@@ -0,0 +1,34 @@
+diff --git a/src/core/initfile.c b/src/core/initfile.c
+index 25cc04143..cb629264d 100644
+--- a/src/core/initfile.c
++++ b/src/core/initfile.c
+@@ -127,8 +127,27 @@ static int get_key_data(GKeyFile *kf, struct settings_access *desc) {
+ 			strs = g_key_file_get_string_list(kf, desc->group, desc->key, &len, NULL);
+ 			if (strs && len > 0) {
+ 				GSList *list = NULL;
+-				for (gsize i = 0; i < len; i++)
+-					list = g_slist_prepend(list, strs[i]);
++				gboolean is_script_path = !strcmp(desc->group, "gui") &&
++						!strcmp(desc->key, "script_path");
++				const gchar *system_scripts = is_script_path ?
++						siril_get_system_data_dir() : NULL;
++				for (gsize i = 0; i < len; i++) {
++					/* The bundled scripts directory is persisted as an
++					 * absolute path that becomes stale whenever Siril is
++					 * upgraded (for instance when the Nix store path
++					 * changes). Replace any such entry with the current
++					 * system data directory so the bundled scripts keep
++					 * being found. */
++					if (system_scripts &&
++							g_str_has_prefix(strs[i], "/nix/store/") &&
++							g_str_has_suffix(strs[i], "/share/siril/scripts")) {
++						list = g_slist_prepend(list,
++								g_build_filename(system_scripts, "scripts", NULL));
++						g_free(strs[i]);
++					} else {
++						list = g_slist_prepend(list, strs[i]);
++					}
++				}
+ 				list = g_slist_reverse(list); // Preserve order
+ 				GSList *old_list = *((GSList**)desc->data);
+ 				if (old_list)
diff --git a/pkgs/by-name/si/siril/use-system-site-packages.patch b/pkgs/by-name/si/siril/use-system-site-packages.patch
new file mode 100644
index 000000000000..e09e355e59ee
--- /dev/null
+++ b/pkgs/by-name/si/siril/use-system-site-packages.patch
@@ -0,0 +1,145 @@
+diff --git a/src/io/siril_pythonmodule.c b/src/io/siril_pythonmodule.c
+index 9201155..e2a75ab 100644
+--- a/src/io/siril_pythonmodule.c
++++ b/src/io/siril_pythonmodule.c
+@@ -1982,6 +1982,36 @@ static gboolean validate_system_python(const gchar *python_exe, GError **error)
+ 	return TRUE;
+ }
+ 
++/* Returns the base prefix (sys.base_prefix) of a Python interpreter, i.e. the
++ * installation the interpreter belongs to. For a venv's interpreter this is the
++ * interpreter the venv was created from. Caller frees the result. */
++static gchar *get_python_base_prefix(const gchar *python_exe) {
++	gchar *argv[] = {
++		(gchar *)python_exe,
++		"-c",
++		"import sys; print(sys.base_prefix)",
++		NULL
++	};
++
++	gchar *stdout_data = NULL;
++	gint exit_status;
++	if (!g_spawn_sync(NULL, argv, NULL,
++					G_SPAWN_SEARCH_PATH | G_SPAWN_STDERR_TO_DEV_NULL,
++					NULL, NULL,
++					&stdout_data, NULL,
++					&exit_status, NULL) || exit_status != 0) {
++		g_free(stdout_data);
++		return NULL;
++	}
++
++	g_strstrip(stdout_data);
++	if (stdout_data[0] == '\0') {
++		g_free(stdout_data);
++		return NULL;
++	}
++	return stdout_data;
++}
++
+ static gboolean validate_venv_health(const gchar *venv_path, GError **error) {
+ 	gchar *python_exe = find_venv_python_exe(venv_path, FALSE);
+ 	if (!python_exe) {
+@@ -1994,6 +2024,57 @@ static gboolean validate_venv_health(const gchar *venv_path, GError **error) {
+ 	gboolean result = TRUE;
+ 	GError *local_error = NULL;
+ 
++	// Ensure the venv was built from the interpreter that is currently selected.
++	gchar *sys_python_exe = g_find_program_in_path(PYTHON_EXE);
++	if (sys_python_exe) {
++		gchar *sys_base_prefix = get_python_base_prefix(sys_python_exe);
++		gchar *venv_base_prefix = get_python_base_prefix(python_exe);
++		if (sys_base_prefix && venv_base_prefix &&
++				g_strcmp0(sys_base_prefix, venv_base_prefix) != 0) {
++			g_set_error(error, G_FILE_ERROR, G_FILE_ERROR_FAILED,
++					"Virtual environment was created from a different "
++					"Python interpreter (%s) than the current one (%s) "
++					"and must be rebuilt.",
++					venv_base_prefix, sys_base_prefix);
++			g_free(sys_base_prefix);
++			g_free(venv_base_prefix);
++			g_free(sys_python_exe);
++			g_free(python_exe);
++			return FALSE;
++		}
++		g_free(sys_base_prefix);
++		g_free(venv_base_prefix);
++		g_free(sys_python_exe);
++	}
++
++	// Ensure the venv was created with system site-packages enabled.
++	gchar *pyvenv_cfg = g_build_filename(venv_path, "pyvenv.cfg", NULL);
++	gchar *cfg_contents = NULL;
++	if (g_file_get_contents(pyvenv_cfg, &cfg_contents, NULL, NULL)) {
++		gboolean has_system_site = FALSE;
++		gchar **lines = g_strsplit(cfg_contents, "\n", -1);
++		for (gchar **line = lines; *line; line++) {
++			gchar *trimmed = g_strstrip(g_strdup(*line));
++			if (g_str_has_prefix(trimmed, "include-system-site-packages")) {
++				has_system_site = g_strrstr(trimmed, "true") != NULL;
++			}
++			g_free(trimmed);
++			if (has_system_site)
++				break;
++		}
++		g_strfreev(lines);
++		g_free(cfg_contents);
++		if (!has_system_site) {
++			g_set_error(error, G_FILE_ERROR, G_FILE_ERROR_FAILED,
++					"Virtual environment was not created with system "
++					"site-packages enabled and must be rebuilt.");
++			g_free(pyvenv_cfg);
++			result = FALSE;
++			goto cleanup;
++		}
++	}
++	g_free(pyvenv_cfg);
++
+ 	// 1. Check Python version
+ 	if (!validate_python_version(python_exe, &local_error)) {
+ 		if (local_error) {
+@@ -2680,6 +2761,22 @@ static gboolean check_or_create_venv(const gchar *project_path, GError **error)
+ 			return FALSE;
+ 		}
+ #endif
++		/* A venv directory can still exist without a usable python
++		 * executable, for instance when the interpreter it was created
++		 * from has been removed and bin/python3 is now a dangling
++		 * symlink. Remove the stale directory so venv creation can
++		 * succeed instead of failing on the leftover symlink. */
++		if (g_file_test(venv_path, G_FILE_TEST_EXISTS)) {
++			GError *del_error = NULL;
++			if (!delete_directory(venv_path, &del_error)) {
++				g_set_error(error, G_FILE_ERROR, G_FILE_ERROR_FAILED,
++						"Failed to remove stale venv: %s",
++						del_error ? del_error->message : "unknown error");
++				g_clear_error(&del_error);
++				g_free(venv_path);
++				return FALSE;
++			}
++		}
+ 	}
+ 
+ 	gboolean success = FALSE;
+@@ -2757,16 +2854,17 @@ static gboolean check_or_create_venv(const gchar *project_path, GError **error)
+ 			goto cleanup;
+ 		}
+ 
+-		argv = g_new0(gchar*, 5);
++		argv = g_new0(gchar*, 6);
+ 		argv[0] = sys_python_exe;
+ 		argv[1] = g_strdup("-m");
+ 		argv[2] = g_strdup("venv");
+-		argv[3] = g_strdup(venv_path);
+-		argv[4] = NULL;
++		argv[3] = g_strdup("--system-site-packages");
++		argv[4] = g_strdup(venv_path);
++		argv[5] = NULL;
+ 
+-		siril_debug_print("Trying venv creation command: %s %s %s %s\n",
++		siril_debug_print("Trying venv creation command: %s %s %s %s %s\n",
+ 						argv[0] ? argv[0] : "(null)",
+-						argv[1], argv[2], argv[3]);
++						argv[1], argv[2], argv[3], argv[4]);
+ 
+ 		gchar *std_out = NULL;
+ 		gchar *std_err = NULL;
