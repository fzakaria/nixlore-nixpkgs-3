From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/steam: only enable 32-bit graphics on x86_64
Date: Sun, 20 Dec 2026 20:18:27 +0000
Message-ID: <605185.patch.b61cb1a453e2@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/b61cb1a453e28a5c4372aface96de6ed75b5a4a8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 7f03504f9ad3..f5872ffaee4a 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -206,7 +206,7 @@ in
     hardware.graphics = {
       # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
       enable = true;
-      enable32Bit = true;
+      enable32Bit = pkgs.stdenv.hostPlatform.isx86_64;
     };
 
     programs.steam.extraPackages = cfg.fontPackages;
