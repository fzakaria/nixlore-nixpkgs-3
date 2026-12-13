From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] yuhaiin: enable version check
Date: Sun, 13 Dec 2026 18:41:06 +0000
Message-ID: <601965.patch.29cace021ea0@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/29cace021ea029cb9764faa6af9f6e2e30089e58
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5defaebff9522d9c32bc0227a8ba50876a6a6964
---
 pkgs/by-name/yu/yuhaiin/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yuhaiin/package.nix b/pkgs/by-name/yu/yuhaiin/package.nix
index 38b91eadb600..f3b5d8b3efdc 100644
--- a/pkgs/by-name/yu/yuhaiin/package.nix
+++ b/pkgs/by-name/yu/yuhaiin/package.nix
@@ -36,9 +36,8 @@ buildGoModule (finalAttrs: {
       "-X ${module}/version.BuildDate=unknown"
     ];
 
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Proxy kit for Linux/Windows/MacOS";
