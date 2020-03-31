From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] php.buildEnv: Put the extraConfig snippet after extensions
Date: Tue, 31 Mar 2020 20:32:01 +0000
Message-ID: <83896.patch.716fd0e2f576@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896/commits/716fd0e2f576c3eeea2a231a259ff67bad3f6594
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure all the extensions are loaded first, then read the custom
config where possible.
---
 pkgs/development/interpreters/php/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index bfb024077c81..3692191e121f 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -178,9 +178,9 @@ let
 
           extNames = map getExtName extList;
           extraInit = writeText "custom-php.ini" ''
-            ${extraConfig}
             ${lib.concatStringsSep "\n"
               (lib.textClosureList extensionTexts extNames)}
+            ${extraConfig}
           '';
         in
           symlinkJoin {
