From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] yetris: enable version check
Date: Thu, 31 Dec 2026 11:24:28 +0000
Message-ID: <609787.patch.bdb45d9093e1@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/bdb45d9093e1dc12156eebd19cd0dce5d7ff4e23
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112428.x3dlGz7RbLMAMDNkmJR1_pySLscldLwxo6I1hFlUNdY@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ie8bbd28a781ea1a731eb460968af9b0a6a6a6964
---
 pkgs/by-name/ye/yetris/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ye/yetris/package.nix b/pkgs/by-name/ye/yetris/package.nix
index 76d4740dcca0..b2e399f810fa 100644
--- a/pkgs/by-name/ye/yetris/package.nix
+++ b/pkgs/by-name/ye/yetris/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
   meta = {
