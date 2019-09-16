From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] Export nixosModules.notDetected
Date: Mon, 16 Sep 2019 13:11:29 +0000
Message-ID: <68897.patch.26e4d09c9cd8@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/26e4d09c9cd847a0453d3edb730b9dfe3b1add57
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/flake.nix b/flake.nix
index b3903f3ae3d4..3c0f6c31cd5a 100644
--- a/flake.nix
+++ b/flake.nix
@@ -42,5 +42,9 @@
       };
 
       legacyPackages = pkgs;
+
+      nixosModules = {
+        notDetected = ./nixos/modules/installer/scan/not-detected.nix;
+      };
     };
 }
