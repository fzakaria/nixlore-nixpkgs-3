From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/36] environment.etc change type: agetty.nix
Date: Sun, 25 Aug 2019 18:40:53 +0000
Message-ID: <67458.patch.8604d9947dd5@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/8604d9947dd515defe1c32712af757f13101fc6f
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/agetty.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/ttys/agetty.nix b/nixos/modules/services/ttys/agetty.nix
index b50de496e975..c07a936c2fd5 100644
--- a/nixos/modules/services/ttys/agetty.nix
+++ b/nixos/modules/services/ttys/agetty.nix
@@ -102,16 +102,13 @@ in
         enable = mkDefault config.boot.isContainer;
       };
 
-    environment.etc = singleton
-      { # Friendly greeting on the virtual consoles.
-        source = pkgs.writeText "issue" ''
+    # Friendly greeting on the virtual consoles.
+    environment.etc."issue".text = ''
 
-          [1;32m${config.services.mingetty.greetingLine}[0m
-          ${config.services.mingetty.helpLine}
+      [1;32m${config.services.mingetty.greetingLine}[0m
+      ${config.services.mingetty.helpLine}
 
-        '';
-        target = "issue";
-      };
+    '';
 
   };
 
