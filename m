From: =?utf-8?q?Silvio_B=C3=B6hler?= <sboehler@noreply.users.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: enable vsock connections
Date: Thu, 12 Dec 2019 23:11:29 +0000
Message-ID: <75581.patch.4b29020758ef@nixpkgs.nixlore.dev>
In-Reply-To: <75581@nixpkgs.nixlore.dev>
References: <75581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75581/commits/4b29020758efae106c83a6d2bf250a58a96c543b
X-GitHub-Login: sboehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If NixOS is run as a Hyper-V guest, enabling vsock transport allows
to use enhanced session mode when connecting from the host operating
system.

Modification is ported from Microsoft's Ubuntu scripts:
https://github.com/microsoft/linux-vm-tools/blob/4dcc278f842ef1de4cc2c7b24ecb1c048415ff07/ubuntu/18.04/install.sh#L47-L55
---
 nixos/modules/services/networking/xrdp.nix    | 21 +++++++++++++++++--
 .../networking/remote/xrdp/default.nix        |  2 +-
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index b7dd1c5d99dd..18689ccb2724 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.xrdp;
-  confDir = pkgs.runCommand "xrdp.conf" { preferLocalBuild = true; } ''
+  confDir = pkgs.runCommand "xrdp.conf" { preferLocalBuild = true; } (''
     mkdir $out
 
     cp ${cfg.package}/etc/xrdp/{km-*,xrdp,sesman,xrdp_keyboard}.ini $out
@@ -32,7 +32,13 @@ let
     LANG=${config.i18n.defaultLocale}\
     LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive
     ' $out/sesman.ini
-  '';
+  '' + optionalString cfg.vsock ''
+    substituteInPlace $out/xrdp.ini \
+      --replace "use_vsock=false" "use_vsock=true" \
+      --replace "security_layer=negotiate" "security_layer=rdp" \
+      --replace "crypt_level=high" "crypt_level=none" \
+      --replace "bitmap_compression=true" "bitmap_compression=false"
+  '');
 in
 {
 
@@ -81,6 +87,17 @@ in
         '';
       };
 
+      vsock = mkOption {
+        type = types.bool;
+        default = false;
+        example = true;
+        description = ''
+          If NixOS is run as a Hyper-V guest, enabling vsock transport allows
+          to use enhanced session mode when connecting from the host operating
+          system.
+        '';
+      };
+
       defaultWindowManager = mkOption {
         type = types.str;
         default = "xterm";
diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index 5d33f186df7b..7adbf3f8ffc7 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -58,7 +58,7 @@ let
       ./bootstrap
     '';
     dontDisableStatic = true;
-    configureFlags = [ "--with-systemdsystemunitdir=/var/empty" "--enable-ipv6" "--enable-jpeg" "--enable-fuse" "--enable-rfxcodec" "--enable-opus" ];
+    configureFlags = [ "--with-systemdsystemunitdir=/var/empty" "--enable-ipv6" "--enable-jpeg" "--enable-fuse" "--enable-rfxcodec" "--enable-opus" "--enable-vsock" ];
 
     installFlags = [ "DESTDIR=$(out)" "prefix=" ];
 
