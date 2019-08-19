From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/gvfs: set GIO_EXTRA_MODULES
Date: Mon, 19 Aug 2019 18:38:06 +0000
Message-ID: <66956.patch.4bb6625767b2@nixpkgs.nixlore.dev>
In-Reply-To: <66956@nixpkgs.nixlore.dev>
References: <66956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66956/commits/4bb6625767b2428cbacb712165f5db63ebadcf66
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gvfs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktops/gvfs.nix b/nixos/modules/services/desktops/gvfs.nix
index 5e18fd4cb702..1d002eac41de 100644
--- a/nixos/modules/services/desktops/gvfs.nix
+++ b/nixos/modules/services/desktops/gvfs.nix
@@ -51,6 +51,9 @@ in
 
     services.udev.packages = [ pkgs.libmtp.bin ];
 
+    # Needed for unwrapped applications
+    environment.variables.GIO_EXTRA_MODULES = [ "${cfg.package}/lib/gio/modules" ];
+
   };
 
 }
