From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nix-option: reactivate
Date: Mon, 23 Mar 2020 17:13:16 +0000
Message-ID: <83229.patch.718095b334bc@nixpkgs.nixlore.dev>
In-Reply-To: <83229@nixpkgs.nixlore.dev>
References: <83229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83229/commits/718095b334bcc6036ee1f4406d9d820915f3d2e7
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/tools.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 655d77db157d..dd89cd3bd279 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -42,10 +42,7 @@ let
     inherit (config.system.nixos-generate-config) configuration;
   };
 
-  nixos-option =
-    if lib.versionAtLeast (lib.getVersion pkgs.nix) "2.4pre"
-    then null
-    else pkgs.callPackage ./nixos-option { };
+  nixos-option = pkgs.callPackage ./nixos-option { };
 
   nixos-version = makeProg {
     name = "nixos-version";
