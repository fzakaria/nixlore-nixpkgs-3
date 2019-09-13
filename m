From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking.nix: make /etc/netgroup empty
Date: Fri, 13 Sep 2019 15:39:47 +0000
Message-ID: <68671.patch.a3ab66c56ee2@nixpkgs.nixlore.dev>
In-Reply-To: <68671@nixpkgs.nixlore.dev>
References: <68671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68671/commits/a3ab66c56ee2375615148748f415604458f0a1a8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nscd complains when we say to cache /etc/netgroup but it doesn’t
actually exist. To silence these (apparently harmless) warning, just
make /etc/netgroup empty on NixOS

Fixes #68603
---
 nixos/modules/services/system/nscd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index e11f7e049d8f..2847def90f5a 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -37,6 +37,10 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    system.activationScripts.netgroup = ''
+      touch /etc/netgroup
+    '';
+
     environment.etc."nscd.conf".text = cfg.config;
 
     systemd.services.nscd =
