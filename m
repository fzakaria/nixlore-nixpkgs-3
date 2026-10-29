From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: enable structuredAttrs by default
Date: Thu, 29 Oct 2026 11:37:06 +0000
Message-ID: <580477.patch.e6adbb05d81b@nixpkgs.nixlore.dev>
In-Reply-To: <580477@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477/commits/e6adbb05d81bf30aebb3c400c2a6ab92ef317e65
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index bafdb90cccf2..acfa790cc11c 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -73,6 +73,8 @@ lib.extendMkDerivation {
       # that won't run within the sandbox.
       buildTestBinaries ? false,
 
+      __structuredAttrs ? true,
+
       ...
     }@args:
     {
@@ -331,6 +333,7 @@ lib.extendMkDerivation {
         '';
 
       strictDeps = true;
+      inherit __structuredAttrs;
 
       inherit allowGoReference;
       disallowedReferences = lib.optional (!finalAttrs.allowGoReference) go;
