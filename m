From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Loads qt plugin paths as registered...
Date: Tue, 24 Jul 2018 05:20:47 +0000
Message-ID: <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047/commits/475c7c591780aa8de54e6f0ed1af13f1d7e23f93
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the list of Qt plugin paths into builds using `qtbase`.

The plugins list will be added to the Qt plugin path through the
additional patch.

This ensures that no special environment is required to get the desired
plugin path for Qt software.

This should fix all issues where Qt is unable to load its platform
plugin.

This may fix the issue where Qt tries to load a mismatched version of a
plugin.
---
 .../libraries/qt-5/5.11/default.nix           |  1 +
 .../qt-5/5.11/qtbase-additional.patch         | 32 +++++++++++
 .../libraries/qt-5/5.12/default.nix           |  1 +
 .../qt-5/5.12/qtbase-additional.patch         | 32 +++++++++++
 .../libraries/qt-5/5.9/default.nix            |  2 +-
 .../qt-5/5.9/qtbase-additional.patch          | 32 +++++++++++
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh | 56 +++++++++++++++++++
 .../libraries/qt-5/modules/qtbase.nix         |  8 ++-
 8 files changed, 162 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch
 create mode 100644 pkgs/development/libraries/qt-5/5.12/qtbase-additional.patch
 create mode 100644 pkgs/development/libraries/qt-5/5.9/qtbase-additional.patch

diff --git a/pkgs/development/libraries/qt-5/5.11/default.nix b/pkgs/development/libraries/qt-5/5.11/default.nix
index 5fbab32acda8..b413d25c6a8f 100644
--- a/pkgs/development/libraries/qt-5/5.11/default.nix
+++ b/pkgs/development/libraries/qt-5/5.11/default.nix
@@ -51,6 +51,7 @@ let
   patches = {
     qtbase = [
       ./qtbase.patch
+      ./qtbase-additional.patch
       ./qtbase-darwin.patch
       ./qtbase-revert-no-macos10.10.patch
       ./qtbase-fixguicmake.patch
diff --git a/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch b/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch
new file mode 100644
index 000000000000..19a4da24774c
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch
@@ -0,0 +1,32 @@
+diff --git a/src/corelib/kernel/qcoreapplication.cpp b/src/corelib/kernel/qcoreapplication.cpp
+index 5ae3fd62e5..ec3fccfc76 100644
+--- a/src/corelib/kernel/qcoreapplication.cpp
++++ b/src/corelib/kernel/qcoreapplication.cpp
+@@ -2533,6 +2533,27 @@ QStringList QCoreApplication::libraryPaths()
+         QStringList *app_libpaths = new QStringList;
+         coreappdata()->app_libpaths.reset(app_libpaths);
+ 
++		{
++			// Start at the binary; this allows us to *always* start by stripping the last part.
++			QStringList components = applicationFilePath().split(QDir::separator());
++
++			// We don't care about /nix/store/nix-support, only /nix/store/*/nix-support
++			// This is why we're checking for more than 3 parts. It will bail out once /nix/xtore/*/nix-support/qt-plugin-paths has been tested.
++			while (components.length() > 3) {
++				components.removeLast();
++				const QString support_plugin_paths = QDir::cleanPath(QDir::separator() + components.join(QDir::separator()) + QStringLiteral("/nix-support/qt-plugin-paths"));
++				if (QFile::exists(support_plugin_paths)) {
++					QFile file(support_plugin_paths);
++					if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
++						QTextStream in(&file);
++						while (!in.atEnd()) {
++							app_libpaths->append(in.readLine());
++						}
++					}
++				}
++			}
++		}
++
+         // Add library paths derived from PATH
+         const QStringList paths = QFile::decodeName(qgetenv("PATH")).split(':');
+         const QString plugindir = QStringLiteral("../" NIXPKGS_QT_PLUGIN_PREFIX);
diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
index 22535deb7678..db2e6326b555 100644
--- a/pkgs/development/libraries/qt-5/5.12/default.nix
+++ b/pkgs/development/libraries/qt-5/5.12/default.nix
@@ -51,6 +51,7 @@ let
   patches = {
     qtbase = [
       ./qtbase.patch
+      ./qtbase-additional.patch
       ./qtbase-darwin.patch
       ./qtbase-revert-no-macos10.10.patch
       ./qtbase-fixguicmake.patch
diff --git a/pkgs/development/libraries/qt-5/5.12/qtbase-additional.patch b/pkgs/development/libraries/qt-5/5.12/qtbase-additional.patch
new file mode 100644
index 000000000000..19a4da24774c
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.12/qtbase-additional.patch
@@ -0,0 +1,32 @@
+diff --git a/src/corelib/kernel/qcoreapplication.cpp b/src/corelib/kernel/qcoreapplication.cpp
+index 5ae3fd62e5..ec3fccfc76 100644
+--- a/src/corelib/kernel/qcoreapplication.cpp
++++ b/src/corelib/kernel/qcoreapplication.cpp
+@@ -2533,6 +2533,27 @@ QStringList QCoreApplication::libraryPaths()
+         QStringList *app_libpaths = new QStringList;
+         coreappdata()->app_libpaths.reset(app_libpaths);
+ 
++		{
++			// Start at the binary; this allows us to *always* start by stripping the last part.
++			QStringList components = applicationFilePath().split(QDir::separator());
++
++			// We don't care about /nix/store/nix-support, only /nix/store/*/nix-support
++			// This is why we're checking for more than 3 parts. It will bail out once /nix/xtore/*/nix-support/qt-plugin-paths has been tested.
++			while (components.length() > 3) {
++				components.removeLast();
++				const QString support_plugin_paths = QDir::cleanPath(QDir::separator() + components.join(QDir::separator()) + QStringLiteral("/nix-support/qt-plugin-paths"));
++				if (QFile::exists(support_plugin_paths)) {
++					QFile file(support_plugin_paths);
++					if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
++						QTextStream in(&file);
++						while (!in.atEnd()) {
++							app_libpaths->append(in.readLine());
++						}
++					}
++				}
++			}
++		}
++
+         // Add library paths derived from PATH
+         const QStringList paths = QFile::decodeName(qgetenv("PATH")).split(':');
+         const QString plugindir = QStringLiteral("../" NIXPKGS_QT_PLUGIN_PREFIX);
diff --git a/pkgs/development/libraries/qt-5/5.9/default.nix b/pkgs/development/libraries/qt-5/5.9/default.nix
index 4acc6a6393f1..301d6cd372eb 100644
--- a/pkgs/development/libraries/qt-5/5.9/default.nix
+++ b/pkgs/development/libraries/qt-5/5.9/default.nix
@@ -38,7 +38,7 @@ let
   srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; };
 
   patches = {
-    qtbase = [ ./qtbase.patch ./qtbase-fixguicmake.patch ] ++ optional stdenv.isDarwin ./qtbase-darwin.patch;
+    qtbase = [ ./qtbase.patch ./qtbase-additional.patch ./qtbase-fixguicmake.patch ] ++ optional stdenv.isDarwin ./qtbase-darwin.patch;
     qtdeclarative = [ ./qtdeclarative.patch ];
     qtscript = [ ./qtscript.patch ];
     qtserialport = [ ./qtserialport.patch ];
diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase-additional.patch b/pkgs/development/libraries/qt-5/5.9/qtbase-additional.patch
new file mode 100644
index 000000000000..19a4da24774c
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.9/qtbase-additional.patch
@@ -0,0 +1,32 @@
+diff --git a/src/corelib/kernel/qcoreapplication.cpp b/src/corelib/kernel/qcoreapplication.cpp
+index 5ae3fd62e5..ec3fccfc76 100644
+--- a/src/corelib/kernel/qcoreapplication.cpp
++++ b/src/corelib/kernel/qcoreapplication.cpp
+@@ -2533,6 +2533,27 @@ QStringList QCoreApplication::libraryPaths()
+         QStringList *app_libpaths = new QStringList;
+         coreappdata()->app_libpaths.reset(app_libpaths);
+ 
++		{
++			// Start at the binary; this allows us to *always* start by stripping the last part.
++			QStringList components = applicationFilePath().split(QDir::separator());
++
++			// We don't care about /nix/store/nix-support, only /nix/store/*/nix-support
++			// This is why we're checking for more than 3 parts. It will bail out once /nix/xtore/*/nix-support/qt-plugin-paths has been tested.
++			while (components.length() > 3) {
++				components.removeLast();
++				const QString support_plugin_paths = QDir::cleanPath(QDir::separator() + components.join(QDir::separator()) + QStringLiteral("/nix-support/qt-plugin-paths"));
++				if (QFile::exists(support_plugin_paths)) {
++					QFile file(support_plugin_paths);
++					if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
++						QTextStream in(&file);
++						while (!in.atEnd()) {
++							app_libpaths->append(in.readLine());
++						}
++					}
++				}
++			}
++		}
++
+         // Add library paths derived from PATH
+         const QStringList paths = QFile::decodeName(qgetenv("PATH")).split(':');
+         const QString plugindir = QStringLiteral("../" NIXPKGS_QT_PLUGIN_PREFIX);
diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 3a558153988c..10553ba30ba3 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -62,3 +62,59 @@ postPatchMkspecs() {
 if [ -z "$dontPatchMkspecs" ]; then
     postPhases="${postPhases}${postPhases:+ }postPatchMkspecs"
 fi
+
+_Qt_sortless_uniq() {
+	# `uniq`, but keeps initial order.
+	# This is to remove risks of combinatorial explosion of plugin paths.
+	cat -n | sort -uk2 | sort -nk1 | cut -f2-
+}
+
+_QtGetPluginPaths() {
+	# Lists all plugin paths for current Qt for given buildInputs and propagatedBuildInputs
+	local i
+	local _i
+	local o
+	local inputs
+
+	# FIXME : this causes output path cycles...
+	# I am unsure if it is even needed, though.
+	## Outputs self's plugins paths
+	#for o in $outputs; do
+	#	o="${!o}/@qtPluginPrefix@"
+	#	if [ -e "$o" ]; then
+	#		echo "$o"
+	#	fi
+	#done
+
+	inputs="$(
+		for i in $buildInputs $propagatedBuildInputs; do
+			echo "$i"
+		done | uniq
+	)"
+
+	for i in $inputs; do
+		_i="$i/@qtPluginPrefix@"
+		if [ -e "$_i" ]; then
+			echo "$_i"
+		fi
+		_i="$i/nix-support/qt-plugin-paths"
+		if [ -e "$_i" ]; then
+			cat "$_i"
+		fi
+	done
+}
+
+postAddPluginPaths() {
+	# Dumps all plugins paths to a nix-support file inside all outputs.
+	local o
+
+	for o in $outputs; do
+		o="${!o}/nix-support"
+		mkdir -p "$o"
+		_QtGetPluginPaths | _Qt_sortless_uniq > $o/qt-plugin-paths
+	done
+}
+
+if [ -z "$dontAddPluginPaths" ]; then
+    postPhases="${postPhases}${postPhases:+ }postAddPluginPaths"
+fi
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index f5f5c69455f5..f96acd7a03b6 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -386,7 +386,13 @@ stdenv.mkDerivation {
           sed -i "$dev/lib/pkgconfig/Qt5Core.pc" \
               -e "/^host_bins=/ c host_bins=$dev/bin"
         ''
-    );
+      )
+    + ''
+        # Adds `qtbase-bin` as a basic dependency to *all* qtbase builds.
+        mkdir -p $dev/nix-support
+        echo "$bin/$qtPluginPrefix" >> $dev/nix-support/qt-plugin-paths
+      ''
+   ;
 
   setupHook = ../hooks/qtbase-setup-hook.sh;
 
