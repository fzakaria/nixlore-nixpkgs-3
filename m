From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] anbox: create /var/lib/anbox on startup
Date: Fri, 15 Jun 2018 18:45:51 +0000
Message-ID: <42076.patch.2800cefac694@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/2800cefac694cda216bdcead17b6fb817ae16639
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/anbox.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index 0d379c8b3822..3dab1e4612f1 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -40,7 +40,10 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "systemd-udev-settle.service" ];
 
-      serviceConfig.ExecStart = "${pkgs.anbox.exe}/bin/anbox container-manager --data-path=/var/lib/anbox --android-image=${pkgs.anbox.image} --privileged";
+      serviceConfig = {
+        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /var/lib/anbox";
+        ExecStart = "${pkgs.anbox}/bin/anbox container-manager --data-path=/var/lib/anbox --android-image=${pkgs.anbox-image} --privileged";
+      };
     };
   };
 
