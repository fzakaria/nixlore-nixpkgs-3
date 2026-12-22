From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qui: run web checks
Date: Tue, 22 Dec 2026 19:01:30 +0000
Message-ID: <606065.patch.8dc1f78d8724@nixpkgs.nixlore.dev>
In-Reply-To: <606065@nixpkgs.nixlore.dev>
References: <606065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606065/commits/8dc1f78d8724cd7721a2d754afbd05ac92584795
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qui/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 809352e62eff..67f710ce0ce9 100644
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
 
