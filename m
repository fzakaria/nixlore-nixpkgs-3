From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nixos/wrappers: expose in system.build
Date: Thu, 24 Dec 2026 09:06:41 +0000
Message-ID: <606823.patch.c84cf745b3dc@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/c84cf745b3dc3b53e5747d4f6438310055c2fdf7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090641.4kfyWTFZjMmRksY5wz6YQaEV6TnoKUgulDdJfJKYOd4@z>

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
