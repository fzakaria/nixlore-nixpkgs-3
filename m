From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] qui: run web checks
Date: Thu, 24 Dec 2026 09:41:39 +0000
Message-ID: <606832.patch.00679d7d08f1@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/00679d7d08f1c7895f620fa44eb5c9f63de32a20
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094139.HIPNX140r0aQERyq7Dig3ZIzy29XjdV3cOHZF7bUHCU@z>

(cherry picked from commit 8dc1f78d8724cd7721a2d754afbd05ac92584795)
---
 pkgs/by-name/qu/qui/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index d8fa3c37e78c..506b6275dbd8 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -99,6 +99,13 @@ buildGoModule (finalAttrs: {
         cp -r dist "$out"
         runHook postInstall
       '';
+
+      doCheck = true;
+      checkPhase = ''
+        runHook preCheck
+        pnpm test
+        runHook postCheck
+      '';
     });
   };
 
