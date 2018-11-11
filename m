From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable more X libraries for no-x-libs options
Date: Sun, 11 Nov 2018 18:17:32 +0000
Message-ID: <50240.patch.a91cb07f46cf@nixpkgs.nixlore.dev>
In-Reply-To: <50240@nixpkgs.nixlore.dev>
References: <50240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50240/commits/a91cb07f46cf2f86cdca0f61780b79db5bb14f10
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index d9ecaa4818ba..b5533370ac43 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -27,6 +27,11 @@ with lib;
     fonts.fontconfig.enable = false;
 
     nixpkgs.overlays = singleton (const (super: {
+      cairo = super.cairo.override { glSupport = false; };
+      libdevil = super.libdevil.override { libGL = null; libX11 = null; };
+      gnupg22 = super.gnupg22.override { guiSupport = false; };
+      gnupg = self.gnupg22;
+
       dbus = super.dbus.override { x11Support = false; };
       networkmanager-fortisslvpn = super.networkmanager-fortisslvpn.override { withGnome = false; };
       networkmanager-l2tp = super.networkmanager-l2tp.override { withGnome = false; };
