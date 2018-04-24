From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colord: fix ColorManager.conf installation path
Date: Tue, 24 Apr 2018 03:45:23 +0000
Message-ID: <39395.patch.8ba30b36bdeb@nixpkgs.nixlore.dev>
In-Reply-To: <39395@nixpkgs.nixlore.dev>
References: <39395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39395/commits/8ba30b36bdebafa5bb46ed02c35d217a0b50a590
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed for colord-1.4.1 in this PR
https://github.com/NixOS/nixpkgs/commit/fabc930dddcfb6dd3dfc6e3b2536219f559353e0

But the fix was lost in the upgrade to 1.4.2. Without this fix, the
`colord.service` crashes, and features like gnome-3's Night Light no
longer work.
---
 pkgs/tools/misc/colord/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
index 9b6330140097..6e5e1b2b6a45 100644
--- a/pkgs/tools/misc/colord/default.nix
+++ b/pkgs/tools/misc/colord/default.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
     "-Denable-docs=false"
   ];
 
+  # Install `ColorManager.conf` under `etc` rather than `share`
+  # See https://github.com/hughsie/colord/issues/61
+  prePatch = ''
+    sed "s/\([[:space:]]*\)install_dir: join_paths(datadir, 'dbus-1', 'system.d') ,/\1install_dir: join_paths(prefix, 'etc', 'dbus-1', 'system.d') ,/" -i data/meson.build
+  '';
+
   nativeBuildInputs = [ meson pkgconfig vala_0_40 ninja gettext libxml2 gobjectIntrospection makeWrapper ];
 
   buildInputs = [ glib polkit gusb lcms2 sqlite systemd dbus bash-completion argyllcms libgudev sane-backends ];
