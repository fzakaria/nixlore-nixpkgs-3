From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] release-unfree-redistributable: always exclude cuda
Date: Fri, 18 Dec 2026 23:02:57 +0000
Message-ID: <604439.patch.b521a4aee766@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/b521a4aee76602830842ca384eeb35ece295c8a6
X-GitHub-Login: Merded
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
