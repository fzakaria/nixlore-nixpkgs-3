From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bamf: generate bamf-2.index
Date: Sat, 09 Feb 2019 03:00:25 +0000
Message-ID: <55470.patch.41c9910b75af@nixpkgs.nixlore.dev>
In-Reply-To: <55470@nixpkgs.nixlore.dev>
References: <55470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55470/commits/41c9910b75af672045268d2d7102df8b9617af98
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bamf wants this index of certain desktop file keys
so I can match application windows to desktop files.

I'm guessing it's obviously faster than enumerating all
the directories for them.

See:  https://git.launchpad.net/bamf/tree/src/bamf-matcher.c
---
 nixos/modules/services/desktops/bamf.nix      |  7 ++
 pkgs/development/libraries/bamf/default.nix   | 14 ++-
 .../libraries/bamf/update-bamf-index.pl       | 85 +++++++++++++++++++
 3 files changed, 105 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/development/libraries/bamf/update-bamf-index.pl

diff --git a/nixos/modules/services/desktops/bamf.nix b/nixos/modules/services/desktops/bamf.nix
index 0928ee81a648..b8b403708f2e 100644
--- a/nixos/modules/services/desktops/bamf.nix
+++ b/nixos/modules/services/desktops/bamf.nix
@@ -19,5 +19,12 @@ with lib;
     services.dbus.packages = [ pkgs.bamf ];
 
     systemd.packages = [ pkgs.bamf ];
+
+    environment.extraSetup = ''
+      if [ -w $out/share/applications ]; then
+          echo "Rebuilding bamf-2.index..."
+          ${pkgs.bamf.update-index} $out/share/applications > $out/share/applications/bamf-2.index
+      fi
+    '';
   };
 }
diff --git a/pkgs/development/libraries/bamf/default.nix b/pkgs/development/libraries/bamf/default.nix
index e741305f9913..e62000081a5e 100644
--- a/pkgs/development/libraries/bamf/default.nix
+++ b/pkgs/development/libraries/bamf/default.nix
@@ -1,6 +1,16 @@
 { stdenv, autoconf, automake, libtool, gnome3, which, fetchgit, libgtop, libwnck3, glib, vala, pkgconfig
 , libstartup_notification, gobject-introspection, gtk-doc, docbook_xsl
-, xorgserver, dbus, python2 }:
+, xorgserver, dbus, python2, perl, substituteAll }:
+
+let
+
+  update-bamf-index = substituteAll {
+    src = ./update-bamf-index.pl;
+    inherit perl;
+    isExecutable = true;
+  };
+
+in
 
 stdenv.mkDerivation rec {
   name = "bamf-${version}";
@@ -40,6 +50,8 @@ stdenv.mkDerivation rec {
     libwnck3
   ];
 
+  passthru.update-index = update-bamf-index;
+
   # Fix hard-coded path
   # https://bugs.launchpad.net/bamf/+bug/1780557
   postPatch = ''
diff --git a/pkgs/development/libraries/bamf/update-bamf-index.pl b/pkgs/development/libraries/bamf/update-bamf-index.pl
new file mode 100755
index 000000000000..5ee175032718
--- /dev/null
+++ b/pkgs/development/libraries/bamf/update-bamf-index.pl
@@ -0,0 +1,85 @@
+#!@perl@/bin/perl
+
+# Taken from ubuntu packaging
+# See: https://git.launchpad.net/bamf/tree/debian/bamfdaemon.postinst
+#
+# Take note that this certainly isn't a robust solution.
+#
+# However the elementary project will eventually remove
+# its depdenence on libbamf and libwnck and migrate to
+# becoming compatable with Wayland.
+#
+# See:
+#
+# - https://github.com/elementary/gala/issues/68
+# - https://github.com/elementary/gala/issues/70
+# - https://github.com/elementary/gala/issues/297
+
+use File::Find;
+my $dir_name;
+
+sub strip_exec
+{
+    my $f = $_;
+    return unless $f =~ /\.desktop$/;
+    return unless ("$File::Find::dir" eq "$dir_name");
+    my @lines;
+    open F, $f;
+    @lines = <F>;
+    close F;
+    my $in_desktop_entry = 0;
+    my $exec = "";
+    my $class = "";
+    my $no_display = "false";
+    my $only_show_in = "";
+
+    foreach (@lines)
+    {
+        if (/^\[\s*(.+)\s*\]/)
+        {
+            $was_in_desktop = $in_desktop_entry;
+            $in_desktop_entry = ($1 eq "Desktop Entry");
+
+            if ($was_in_desktop and !$in_desktop_entry)
+            {
+                last;
+            }
+        }
+
+        if ($in_desktop_entry)
+        {
+            if (/^Exec=(.+)$/)
+            {
+                $exec = $1;
+                $exec =~ s/^\s+|\s+$//g;
+            }
+
+            if (/^NoDisplay=(.+)$/)
+            {
+                $no_display = $1;
+                $no_display =~ s/^\s+|\s+$//g;
+            }
+
+            if (/^OnlyShowIn=(.+)$/)
+            {
+                $only_show_in = $1;
+                $only_show_in =~ s/^\s+|\s+$//g;
+            }
+
+            if (/^StartupWMClass=(.+)$/)
+            {
+                $class = $1;
+                $class =~ s/^\s+|\s+$//g;
+            }
+        }
+    }
+
+    if ($exec ne "")
+    {
+        print "$f\t$exec\t$class\t$only_show_in\t$no_display\n";
+    }
+};
+
+$dir_name = $ARGV[-1];
+$dir_name = $1 if($dir_name=~/(.*)\/$/);
+find(\&strip_exec, $dir_name);
