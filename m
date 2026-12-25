From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-unfree-redistributable: always exclude cuda
Date: Fri, 25 Dec 2026 09:56:54 +0000
Message-ID: <607164.patch.53a1f65b0daf@nixpkgs.nixlore.dev>
In-Reply-To: <607164@nixpkgs.nixlore.dev>
References: <607164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607164/commits/53a1f65b0daf3c4abcfff75ebdd33d3d9278b671
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from b76e00dfdd452073b276af5ace43593704ca8dd2
---
 pkgs/top-level/release-unfree-redistributable.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-unfree-redistributable.nix b/pkgs/top-level/release-unfree-redistributable.nix
index 8ec12c4c4d2e..66591436dfaf 100644
--- a/pkgs/top-level/release-unfree-redistributable.nix
+++ b/pkgs/top-level/release-unfree-redistributable.nix
@@ -106,11 +106,12 @@ let
     && (isRedistributable pkg)
     && (isSource pkg)
     && (canSubstituteSrc pkg)
+    && (isNotCudaPackage attrPath)
     && (
       full
       ||
         # We only build these heavy packages on releases
-        ((isNotCudaPackage attrPath) && (isNotLinuxKernel attrPath))
+        (isNotLinuxKernel attrPath)
     );
 
   packages = packagesWith "" cond pkgs;
