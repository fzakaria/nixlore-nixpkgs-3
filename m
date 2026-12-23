From: "Fabio Batista" <fabio@atelie.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpaste: enable optional features explicitly
Date: Wed, 23 Dec 2026 18:35:16 +0000
Message-ID: <606573.patch.1a7ce9efee01@nixpkgs.nixlore.dev>
In-Reply-To: <606573@nixpkgs.nixlore.dev>
References: <606573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606573/commits/1a7ce9efee015063ffdae3c4664e94de1311915e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The encryption, sqlite, libsecret and pwquality meson options are features
that default to auto. They were only enabled as a side effect of the meson
setup hook's -Dauto_features=enabled, so a missing dependency would silently
drop the feature instead of failing the build. Request them explicitly.

Move the 51.3 release note to 27.05, now that 26.11 is branched off.

(cherry picked from commit d0b81759b62ee4769f354d5472cfb05614de3da5)
---
 doc/release-notes/rl-2611.section.md |  5 -----
 doc/release-notes/rl-2705.section.md |  5 +++++
 pkgs/by-name/gp/gpaste/package.nix   | 11 +++++++----
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index e596193fa064..e99fd01dbfa8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -119,11 +119,6 @@
 
 - `geeqie` has been updated to 3.3, which ports it from GTK3 to GTK4. All `--action` command-line parameters have changed and some default shortcuts now follow GNOME conventions. On first start, shortcuts and `geeqierc.xml` are converted one way, and the old file is kept as a backup. Standalone collection windows were removed in 3.2. See the [upstream NEWS](https://github.com/BestImageViewer/geeqie/blob/v3.3/NEWS).
 
-- `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
-  It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
-  The GNOME Shell extension requires GNOME Shell 51.
-  On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
-
 - []{#x86_64-darwin-26.11}
 
   Support for `x86_64-darwin` has been dropped, due to Apple’s deprecation of the platform and limited build infrastructure and developer time.
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b79171f41fac..94cc0efc5d02 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -11,6 +11,11 @@
 
 - Create the first release note entry in this section!
 
+- `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
+  It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
+  The GNOME Shell extension requires GNOME Shell 51.
+  On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
index 0c8b89ebab50..42752325d308 100644
--- a/pkgs/by-name/gp/gpaste/package.nix
+++ b/pkgs/by-name/gp/gpaste/package.nix
@@ -59,10 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     pango
 
-    # The meson setup hook builds with -Dauto_features=enabled, so the optional
-    # features (history encryption, the SQLite storage backend, remembering the
-    # passphrase in the keyring and the password strength rating) need their
-    # dependencies present.
+    # Dependencies of the optional features enabled in mesonFlags below:
+    # history encryption, the SQLite storage backend, remembering the passphrase
+    # in the keyring and the password strength rating.
     libpwquality
     libsecret
     libsodium
@@ -85,6 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
+    (lib.mesonEnable "encryption" true)
+    (lib.mesonEnable "sqlite" true)
+    (lib.mesonEnable "libsecret" true)
+    (lib.mesonEnable "pwquality" true)
     (lib.mesonOption "control-center-keybindings-dir" "${placeholder "out"}/share/gnome-control-center/keybindings")
     (lib.mesonOption "dbus-services-dir" "${placeholder "out"}/share/dbus-1/services")
     (lib.mesonOption "dbus-interfaces-dir" "${placeholder "out"}/share/dbus-1/interfaces")
