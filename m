From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.at-spi2-core: fix service not found error
Date: Fri, 01 Sep 2017 15:24:34 +0000
Message-ID: <28856.patch.137db3efb518@nixpkgs.nixlore.dev>
In-Reply-To: <28856@nixpkgs.nixlore.dev>
References: <28856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28856/commits/137db3efb5180889dfb8b0ba786eaae0dc7676d9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service was not registered as a systemd service resulting in errors
in the system journal every time a GNOME application was launched.

See: #16327
---
 nixos/modules/services/desktops/gnome3/at-spi2-core.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
index 6e4c59f4bb37..55ed2d9ee21b 100644
--- a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
+++ b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
@@ -34,6 +34,8 @@ with lib;
 
     services.dbus.packages = [ pkgs.at_spi2_core ];
 
+    systemd.packages = [ pkgs.at_spi2_core ];
+
   };
 
 }
