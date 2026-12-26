From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/wrappers: expose in system.build
Date: Sat, 26 Dec 2026 18:21:11 +0000
Message-ID: <607723.patch.c84cf745b3dc@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723/commits/c84cf745b3dc3b53e5747d4f6438310055c2fdf7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226182111.tSe-2bYcacXK06EFH-Ik7AjxkRJrOTk4bsakzysza6w@z>

---
 nixos/modules/security/wrappers/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7d1c24674d09..d9f8bcc4666e 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -289,6 +289,9 @@ in
         umount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/umount";
       };
 
+    # Expose them so it'd be easier to inspect them without building the full system
+    system.build.securityWrappers = lib.mapAttrs (_: wrap: securityWrapper wrap.source) wrappers;
+
     # Make sure our wrapperDir exports to the PATH env variable when
     # initializing the shell
     environment.extraInit = ''
