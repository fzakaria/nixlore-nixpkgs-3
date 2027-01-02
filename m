From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: set maxWorkers for web tests
Date: Sat, 02 Jan 2027 08:40:20 +0000
Message-ID: <610488.patch.b68dcaf8ca1e@nixpkgs.nixlore.dev>
In-Reply-To: <610488@nixpkgs.nixlore.dev>
References: <610488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610488/commits/b68dcaf8ca1ef4d56464222ce225307caf73c806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8416296c971d32d5f991094c9c03d3d054c86e8a)
---
 pkgs/by-name/qu/qui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index b11382c180c7..0afca09ce6ba 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -99,7 +99,7 @@ buildGoModule (finalAttrs: {
       doCheck = true;
       checkPhase = ''
         runHook preCheck
-        pnpm test
+        pnpm test --maxWorkers="$NIX_BUILD_CORES"
         runHook postCheck
       '';
     });
