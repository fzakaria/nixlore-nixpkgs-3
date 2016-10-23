From: "Kai Harries" <kai.harries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] network-manager: give path to pppd executable
Date: Sun, 23 Oct 2016 18:29:19 +0000
Message-ID: <19812.patch.94f5317ee5ee@nixpkgs.nixlore.dev>
In-Reply-To: <19812@nixpkgs.nixlore.dev>
References: <19812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19812/commits/94f5317ee5ee461b6b2fe163079e539c2503934d
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue I have faced when trying to connect to the internet
via wwan gsm modem.
---
 .../tools/networking/network-manager/PppdPath.patch | 13 +++++++++++++
 pkgs/tools/networking/network-manager/default.nix   |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/networking/network-manager/PppdPath.patch

diff --git a/pkgs/tools/networking/network-manager/PppdPath.patch b/pkgs/tools/networking/network-manager/PppdPath.patch
new file mode 100644
index 000000000000..98c1308e4dbf
--- /dev/null
+++ b/pkgs/tools/networking/network-manager/PppdPath.patch
@@ -0,0 +1,13 @@
+diff --git a/src/ppp-manager/nm-ppp-manager.c b/src/ppp-manager/nm-ppp-manager.c
+index 89a7add..ae99eb4 100644
+--- a/src/ppp-manager/nm-ppp-manager.c
++++ b/src/ppp-manager/nm-ppp-manager.c
+@@ -843,7 +843,7 @@ create_pppd_cmd_line (NMPPPManager *self,
+ 
+ 	g_return_val_if_fail (setting != NULL, NULL);
+ 
+-	pppd_binary = nm_utils_find_helper ("pppd", NULL, err);
++	pppd_binary = nm_utils_find_helper ("pppd", PPPD_PATH, err);
+ 	if (!pppd_binary)
+ 		return NULL;
+ 
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 608b9ea17fe1..d96bc08495f0 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
     "--with-libsoup=yes"
   ];
 
+  patches = [ ./PppdPath.patch ];
+
   buildInputs = [ systemd libgudev libnl libuuid polkit ppp libndp
                   bluez5 dnsmasq gobjectIntrospection modemmanager readline newt libsoup ];
 
