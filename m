From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] yuhaiin: enable version check
Date: Thu, 31 Dec 2026 11:24:38 +0000
Message-ID: <609787.patch.29cace021ea0@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/29cace021ea029cb9764faa6af9f6e2e30089e58
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112438.0vNsZrXnVHijwMiptVY8sCrAl0azUXND3hZ1k0nEnO8@z>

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
