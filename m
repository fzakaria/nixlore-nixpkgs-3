From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add vte on terminal.js
Date: Sat, 28 Sep 2019 12:27:20 +0000
Message-ID: <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834/commits/e4e57dc437b664f70a4e2d1396e6b64a0eb2201c
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/drop-down-terminal/default.nix |  6 +++++-
 .../drop-down-terminal/fix_gjs.patch          | 20 -------------------
 .../fix_vte_and_gjs_on_extension.patch        | 20 +++++++++++++++++++
 .../fix_vte_on_terminal.patch                 | 12 +++++++++++
 4 files changed, 37 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
 create mode 100644 pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_and_gjs_on_extension.patch
 create mode 100644 pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_on_terminal.patch

diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix
index 021c29cc4c76..e4cb3211250c 100644
--- a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix
@@ -15,10 +15,14 @@ stdenv.mkDerivation rec {
 
   patches = [
     (substituteAll {
-      src = ./fix_gjs.patch;
+      src = ./fix_vte_and_gjs_on_extension.patch;
       vte = vte;
       gjs = gnome3.gjs;
     })
+    (substituteAll {
+      src = ./fix_vte_on_terminal.patch;
+      vte = vte;
+    })
   ];
 
   installPhase = ''
diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
deleted file mode 100644
index 9c2ae2078ba6..000000000000
--- a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/drop-down-terminal@gs-extensions.zzrough.org/extension.js
-+++ b/drop-down-terminal@gs-extensions.zzrough.org/extension.js
-@@ -15,6 +15,8 @@
- 
- // Author: Stéphane Démurget <stephane.demurget@free.fr>
- 
-+imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/girepository-1.0')
-+
- const Lang = imports.lang;
- const Gettext = imports.gettext.domain("drop-down-terminal");
- const Mainloop = imports.mainloop;
-@@ -653,7 +655,7 @@ const DropDownTerminalExtension = new Lang.Class({
-         this._killingChild = false;
- 
-         // finds the forking arguments
--        let args = ["gjs", GLib.build_filenamev([Me.path, "terminal.js"]), Me.path];
-+        let args = ["@gjs@/bin/gjs", GLib.build_filenamev([Me.path, "terminal.js"]), Me.path];
- 
-         // forks the process
-         debug("forking '" + args.join(" ") + "'");
diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_and_gjs_on_extension.patch b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_and_gjs_on_extension.patch
new file mode 100644
index 000000000000..9c2ae2078ba6
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_and_gjs_on_extension.patch
@@ -0,0 +1,20 @@
+--- a/drop-down-terminal@gs-extensions.zzrough.org/extension.js
++++ b/drop-down-terminal@gs-extensions.zzrough.org/extension.js
+@@ -15,6 +15,8 @@
+ 
+ // Author: Stéphane Démurget <stephane.demurget@free.fr>
+ 
++imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/girepository-1.0')
++
+ const Lang = imports.lang;
+ const Gettext = imports.gettext.domain("drop-down-terminal");
+ const Mainloop = imports.mainloop;
+@@ -653,7 +655,7 @@ const DropDownTerminalExtension = new Lang.Class({
+         this._killingChild = false;
+ 
+         // finds the forking arguments
+-        let args = ["gjs", GLib.build_filenamev([Me.path, "terminal.js"]), Me.path];
++        let args = ["@gjs@/bin/gjs", GLib.build_filenamev([Me.path, "terminal.js"]), Me.path];
+ 
+         // forks the process
+         debug("forking '" + args.join(" ") + "'");
diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_on_terminal.patch b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_on_terminal.patch
new file mode 100644
index 000000000000..4f7ce924699a
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_vte_on_terminal.patch
@@ -0,0 +1,12 @@
+--- a/drop-down-terminal@gs-extensions.zzrough.org/terminal.js
++++ b/drop-down-terminal@gs-extensions.zzrough.org/terminal.js
+@@ -14,6 +14,9 @@
+ // along with this program.  If not, see <http://www.gnu.org/licenses/>.
+ 
+ // Author: Stéphane Démurget <stephane.demurget@free.fr>
++
++imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/girepository-1.0')
++
+ const Lang = imports.lang;
+ 
+ const Pango = imports.gi.Pango;
