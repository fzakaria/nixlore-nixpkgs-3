From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/locate: only create output directory if != /var/cache
Date: Tue, 11 Feb 2020 11:40:06 +0000
Message-ID: <79820.patch.8e8ad8054ed1@nixpkgs.nixlore.dev>
In-Reply-To: <79820@nixpkgs.nixlore.dev>
References: <79820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79820/commits/8e8ad8054ed1ee7da9036f4a783b613fa4f01c2e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already create /var/cache as part of systemd default rules.

Continuation of:
https://github.com/NixOS/nixpkgs/commit/c9d6dee9e469fe752bacf3fb885e23e4e01e7b8f

Reported in:
https://github.com/NixOS/nixpkgs/pull/79022#issuecomment-584497397
---
 nixos/modules/misc/locate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 449149e4bb65..f3d2bf6b3e62 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -128,7 +128,7 @@ in {
 
     # directory creation needs to be separated from main service
     # because ReadWritePaths fails when the directory doesn't already exist
-    systemd.tmpfiles.rules = [ "d ${dirOf cfg.output} 0755 root root -" ];
+    systemd.tmpfiles.rules = mkIf ((dirOf cfg.output) != "/var/cache") [ "d ${dirOf cfg.output} 0755 root root -" ];
 
     systemd.services.update-locatedb =
       { description = "Update Locate Database";
