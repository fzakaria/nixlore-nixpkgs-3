From: "ckgxrg" <ckgxrg@ckgxrg.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pay-respects: change nushell executable to nu
Date: Wed, 30 Dec 2026 06:24:31 +0000
Message-ID: <609307.patch.153aa31c6926@nixpkgs.nixlore.dev>
In-Reply-To: <609307@nixpkgs.nixlore.dev>
References: <609307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609307/commits/153aa31c69269ac468d7de268271584a891303b7
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/pay-respects.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
index 966bfe0acc05..403172657a04 100644
--- a/nixos/modules/programs/pay-respects.nix
+++ b/nixos/modules/programs/pay-respects.nix
@@ -189,7 +189,7 @@ in
       nushell.interactiveShellInit = optionalString config.programs.nushell.enable ''
         source ${
           pkgs.runCommand "pay-respects-nushell-config.nu" { } ''
-            ${getExe finalPackage} nushell --alias ${cfg.alias} > "$out"
+            ${getExe finalPackage} nu --alias ${cfg.alias} > "$out"
           ''
         }
       '';
