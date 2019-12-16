From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] iwd: add patch to avoid modification of config files managed by Nix
Date: Mon, 16 Dec 2019 21:54:31 +0000
Message-ID: <75800.patch.70dac67e2763@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800/commits/70dac67e2763420e247b64cfe5ca07ea6bb8e210
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...nnect_psk-check-if-the-config-file-f.patch | 72 +++++++++++++++++++
 pkgs/os-specific/linux/iwd/default.nix        | 12 +++-
 2 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch

diff --git a/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch b/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch
new file mode 100644
index 000000000000..25341f3d034a
--- /dev/null
+++ b/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch
@@ -0,0 +1,72 @@
+From bd0a222cca9973d7662a92c794ae04b40c29d914 Mon Sep 17 00:00:00 2001
+From: Maximilian Bosch <maximilian@mbosch.me>
+Date: Thu, 30 Jul 2020 00:43:20 +0200
+Subject: [PATCH] agent/network_connect_psk: check if the config-file for the
+ SSID points to a store path
+
+If the network is declaratively configured by NixOS, it must not be
+modified imperatively.
+---
+ src/dbus.c    |  6 ++++++
+ src/dbus.h    |  1 +
+ src/network.c | 14 +++++++++++++-
+ 3 files changed, 20 insertions(+), 1 deletion(-)
+
+diff --git a/src/dbus.c b/src/dbus.c
+index ceede5c..f8b8109 100644
+--- a/src/dbus.c
++++ b/src/dbus.c
+@@ -114,6 +114,12 @@ struct l_dbus_message *dbus_error_not_supported(struct l_dbus_message *msg)
+ 					"Operation not supported");
+ }
+ 
++struct l_dbus_message *dbus_error_file_is_a_nix_store_path(struct l_dbus_message *msg, char *ssid)
++{
++	return l_dbus_message_new_error(msg, IWD_SERVICE ".NotSupportNixOS",
++					"Cannot update SSID %s as it's configured in a file that points to a store path! Please update your NixOS config accordingly!", ssid);
++}
++
+ struct l_dbus_message *dbus_error_no_agent(struct l_dbus_message *msg)
+ {
+ 	return l_dbus_message_new_error(msg, IWD_SERVICE ".NoAgent",
+diff --git a/src/dbus.h b/src/dbus.h
+index ebae85d..adb0241 100644
+--- a/src/dbus.h
++++ b/src/dbus.h
+@@ -59,6 +59,7 @@ struct l_dbus_message *dbus_error_invalid_format(struct l_dbus_message *msg);
+ struct l_dbus_message *dbus_error_already_exists(struct l_dbus_message *msg);
+ struct l_dbus_message *dbus_error_not_found(struct l_dbus_message *msg);
+ struct l_dbus_message *dbus_error_not_supported(struct l_dbus_message *msg);
++struct l_dbus_message *dbus_error_file_is_a_nix_store_path(struct l_dbus_message *msg, char *ssid);
+ struct l_dbus_message *dbus_error_no_agent(struct l_dbus_message *msg);
+ struct l_dbus_message *dbus_error_not_connected(struct l_dbus_message *msg);
+ struct l_dbus_message *dbus_error_not_configured(struct l_dbus_message *msg);
+diff --git a/src/network.c b/src/network.c
+index 70541b5..d510f5e 100644
+--- a/src/network.c
++++ b/src/network.c
+@@ -851,8 +851,20 @@ static struct l_dbus_message *network_connect_psk(struct network *network,
+ 
+ 	l_debug("ask_passphrase: %s",
+ 		network->ask_passphrase ? "true" : "false");
+-
+ 	if (network->ask_passphrase) {
++		char store_dir[] = "@storeDir@";
++		char full_path[PATH_MAX];
++		char *cfgpath;
++		if (network->info != NULL) {
++			cfgpath = network->info->ops->get_file_path(network->info);
++			int ret = readlink(cfgpath, full_path, sizeof(full_path));
++			l_free(cfgpath);
++
++			if (ret != -1 && strncmp(full_path, store_dir, strlen(store_dir)) == 0) {
++				return dbus_error_file_is_a_nix_store_path(message, network->ssid);
++			}
++		}
++
+ 		network->ask_passphrase = false;
+ 
+ 		network->agent_request =
+-- 
+2.25.4
+
diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
index fd34440f6036..2c1a3a177987 100644
--- a/pkgs/os-specific/linux/iwd/default.nix
+++ b/pkgs/os-specific/linux/iwd/default.nix
@@ -9,6 +9,7 @@
 , readline
 , openssl
 , python3Packages
+, substituteAll
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,13 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" ];
 
+  patches = [
+    (substituteAll {
+      src = ./0001-agent-network_connect_psk-check-if-the-config-file-f.patch;
+      inherit (builtins) storeDir;
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     docutils
@@ -54,7 +62,7 @@ stdenv.mkDerivation rec {
     "--with-systemd-networkdir=${placeholder "out"}/lib/systemd/network/"
   ];
 
-  postUnpack = ''
+  postPatch = ''
     patchShebangs .
   '';
 
@@ -85,6 +93,6 @@ stdenv.mkDerivation rec {
     description = "Wireless daemon for Linux";
     license = licenses.lgpl21;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ dtzWill fpletz ];
+    maintainers = with maintainers; [ dtzWill fpletz ma27 ];
   };
 }
