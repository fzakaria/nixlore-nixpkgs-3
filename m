From: "Erlend Pedersen" <erlendpe@online.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth service: fix symlink to defaults
Date: Tue, 24 Oct 2017 18:40:07 +0000
Message-ID: <30774.patch.3f013b806b4e@nixpkgs.nixlore.dev>
In-Reply-To: <30774@nixpkgs.nixlore.dev>
References: <30774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30774/commits/3f013b806b4e9db1c6d8190d1bf6189d80ba736d
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlink for plymouthd.defaults was pointing to nonexisting target
because of a spelling error.
---
 nixos/modules/system/boot/plymouth.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index d45b1686c1ea..0938d22a45b8 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -72,7 +72,7 @@ in
     environment.systemPackages = [ plymouth ];
 
     environment.etc."plymouth/plymouthd.conf".source = configFile;
-    environment.etc."plymouth/plymouthd.defaults".source = "${plymouth}/share/plymouth/plymouth.defaults";
+    environment.etc."plymouth/plymouthd.defaults".source = "${plymouth}/share/plymouth/plymouthd.defaults";
     environment.etc."plymouth/logo.png".source = cfg.logo;
     environment.etc."plymouth/themes".source = "${themesEnv}/share/plymouth/themes";
     # XXX: Needed because we supply a different set of plugins in initrd.
