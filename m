From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox: fix reported version string
Date: Tue, 15 Dec 2026 14:45:35 +0000
Message-ID: <602797.patch.0c32e1b7c9d8@nixpkgs.nixlore.dev>
In-Reply-To: <602797@nixpkgs.nixlore.dev>
References: <602797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602797/commits/0c32e1b7c9d823ab3aff7ab135ab8586fe313c80
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream 1.8.2.6 release still sets version="1.8.2.5" in every
script, so `distrobox --version` and the other commands report the
wrong version.

Add a patch that bumps the hardcoded version string to 1.8.2.6 in all
distrobox-* scripts and the install script.

See https://github.com/NixOS/nixpkgs/pull/595737#issuecomment-7411514643
---
 .../di/distrobox/fix-version-1-8-2-6.patch    | 182 ++++++++++++++++++
 pkgs/by-name/di/distrobox/package.nix         |   2 +
 2 files changed, 184 insertions(+)
 create mode 100644 pkgs/by-name/di/distrobox/fix-version-1-8-2-6.patch

diff --git a/pkgs/by-name/di/distrobox/fix-version-1-8-2-6.patch b/pkgs/by-name/di/distrobox/fix-version-1-8-2-6.patch
new file mode 100644
index 000000000000..144ad810e6f1
--- /dev/null
+++ b/pkgs/by-name/di/distrobox/fix-version-1-8-2-6.patch
@@ -0,0 +1,182 @@
+diff --git a/distrobox b/distrobox
+index 08eaeb4..aa006b0 100755
+--- a/distrobox
++++ b/distrobox
+@@ -22,7 +22,7 @@
+ set -o errexit
+ set -o nounset
+ 
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # show_help will print usage to stdout.
+ # Arguments:
+diff --git a/distrobox-assemble b/distrobox-assemble
+index b018b88..b4fb1e8 100755
+--- a/distrobox-assemble
++++ b/distrobox-assemble
+@@ -38,7 +38,7 @@ root_flag=""
+ tmpfile="$(mktemp -u)"
+ tmp_download_file="$(mktemp -u)"
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ # initializing block of variables used in the manifest
+ additional_flags=""
+ additional_packages=""
+diff --git a/distrobox-create b/distrobox-create
+index a1a2b35..8bd5dd7 100755
+--- a/distrobox-create
++++ b/distrobox-create
+@@ -107,7 +107,7 @@ distrobox_hostexec_path="$(cd "$(dirname "${0}")" && pwd)/distrobox-host-exec"
+ [ "${container_user_uid}" -eq 0 ] && rootful=1 || rootful=0
+ userns_nolimit=0
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ app_cache_dir=${XDG_CACHE_HOME:-"${HOME}/.cache"}/distrobox
+ 
+diff --git a/distrobox-enter b/distrobox-enter
+index bc3344e..a199438 100755
+--- a/distrobox-enter
++++ b/distrobox-enter
+@@ -109,7 +109,7 @@ headless=0
+ skip_workdir=0
+ verbose=0
+ clean_path=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # Source configuration files, this is done in an hierarchy so local files have
+ # priority over system defaults
+diff --git a/distrobox-ephemeral b/distrobox-ephemeral
+index b505f5b..ee93621 100755
+--- a/distrobox-ephemeral
++++ b/distrobox-ephemeral
+@@ -55,7 +55,7 @@ extra_flags=""
+ # There's no need for them to pass the --root flag option in such cases.
+ [ "$(id -ru)" -eq 0 ] && rootful=1 || rootful=0
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ container_additional_packages=""
+ container_init_hook=" "
+ container_manager_additional_flags=""
+diff --git a/distrobox-export b/distrobox-export
+index 54f8cf9..c466c4b 100755
+--- a/distrobox-export
++++ b/distrobox-export
+@@ -49,7 +49,7 @@ is_sudo=0
+ rootful=""
+ sudo_prefix=""
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ sudo_askpass_path="${dest_path}/distrobox_sudo_askpass"
+ sudo_askpass_script="#!/bin/sh
+diff --git a/distrobox-generate-entry b/distrobox-generate-entry
+index 13fc006..70c087b 100755
+--- a/distrobox-generate-entry
++++ b/distrobox-generate-entry
+@@ -54,7 +54,7 @@ icon="auto"
+ icon_default="${XDG_DATA_HOME:-${HOME}/.local/share}/icons/terminal-distrobox-icon.svg"
+ verbose=0
+ online=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # Source configuration files, this is done in an hierarchy so local files have
+ # priority over system defaults
+diff --git a/distrobox-host-exec b/distrobox-host-exec
+index 9458077..30105b7 100755
+--- a/distrobox-host-exec
++++ b/distrobox-host-exec
+@@ -36,7 +36,7 @@ host_spawn_version="v1.6.0"
+ download_command=""
+ sudo_command=""
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # show_help will print usage to stdout.
+ # Arguments:
+diff --git a/distrobox-init b/distrobox-init
+index 63826ca..0fcd632 100755
+--- a/distrobox-init
++++ b/distrobox-init
+@@ -74,7 +74,7 @@ pre_init_hook=""
+ rootful=0
+ upgrade=0
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # show_help will print usage to stdout.
+ # Arguments:
+diff --git a/distrobox-list b/distrobox-list
+index 4e6fc8f..b2c5886 100755
+--- a/distrobox-list
++++ b/distrobox-list
+@@ -49,7 +49,7 @@ no_color=0
+ # There's no need for them to pass the --root flag option in such cases.
+ [ "$(id -ru)" -eq 0 ] && rootful=1 || rootful=0
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ container_manager="autodetect"
+ 
+ # Source configuration files, this is done in an hierarchy so local files have
+diff --git a/distrobox-rm b/distrobox-rm
+index 6037c62..efb8c51 100755
+--- a/distrobox-rm
++++ b/distrobox-rm
+@@ -60,7 +60,7 @@ non_interactive=0
+ verbose=0
+ rm_home=0
+ response_rm_home="N"
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # Source configuration files, this is done in an hierarchy so local files have
+ # priority over system defaults
+diff --git a/distrobox-stop b/distrobox-stop
+index 762da96..ecd5167 100755
+--- a/distrobox-stop
++++ b/distrobox-stop
+@@ -58,7 +58,7 @@ non_interactive=0
+ # There's no need for them to pass the --root flag option in such cases.
+ [ "$(id -ru)" -eq 0 ] && rootful=1 || rootful=0
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # Source configuration files, this is done in an hierarchy so local files have
+ # priority over system defaults
+diff --git a/distrobox-upgrade b/distrobox-upgrade
+index e39b3de..599e85f 100755
+--- a/distrobox-upgrade
++++ b/distrobox-upgrade
+@@ -44,7 +44,7 @@ distrobox_flags=""
+ distrobox_path="$(dirname "$(realpath "${0}")")"
+ rootful=0
+ verbose=0
+-version="1.8.2.5"
++version="1.8.2.6"
+ 
+ # Source configuration files, this is done in an hierarchy so local files have
+ # priority over system defaults
+diff --git a/install b/install
+index f3996a9..49ff96d 100755
+--- a/install
++++ b/install
+@@ -22,7 +22,7 @@
+ next=0
+ no_color=0
+ verbose=0
+-version=1.8.2.5
++version=1.8.2.6
+ 
+ # show_help will print usage to stdout.
+ # Arguments:
diff --git a/pkgs/by-name/di/distrobox/package.nix b/pkgs/by-name/di/distrobox/package.nix
index 194f064deb24..3bd1e68695a9 100644
--- a/pkgs/by-name/di/distrobox/package.nix
+++ b/pkgs/by-name/di/distrobox/package.nix
@@ -28,6 +28,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   patches = [
     # https://github.com/89luca89/distrobox/issues/408
     ./relative-default-icon.patch
+    # https://github.com/NixOS/nixpkgs/pull/595737#issuecomment-7411514643
+    ./fix-version-1-8-2-6.patch
   ];
 
   installPhase = ''
