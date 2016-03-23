From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use ping/ping6 from iputils
Date: Wed, 23 Mar 2016 13:15:14 +0000
Message-ID: <14155.patch.6b062fd3b2f9@nixpkgs.nixlore.dev>
In-Reply-To: <14155@nixpkgs.nixlore.dev>
References: <14155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14155/commits/6b062fd3b2f908488a1fd0c7540d671b4f5952e7
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index adfb7c1c53ee..2474aa9287b2 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     substituteInPlace tools/glib-mkenums --replace /usr/bin/perl ${perl}/bin/perl
     # handles both ping and ping6
-    substituteInPlace src/devices/nm-device.c --replace /usr/bin/ping /var/setuid-wrappers/ping
+    substituteInPlace src/devices/nm-device.c --replace /usr/bin/ping ${pkgs.iputils}/bin/ping
     substituteInPlace src/NetworkManagerUtils.c --replace /sbin/modprobe /run/current-system/sw/sbin/modprobe
     substituteInPlace data/85-nm-unmanaged.rules \
       --replace /bin/sh ${stdenv.shell} \
