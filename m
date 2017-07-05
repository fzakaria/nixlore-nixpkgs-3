From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] NixOS Snapper: added missing option description
Date: Wed, 05 Jul 2017 14:56:58 +0000
Message-ID: <27154.patch.d280a6ec4f51@nixpkgs.nixlore.dev>
In-Reply-To: <27154@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154/commits/d280a6ec4f51981bb56b3978525d77b8343dc524
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 922b3b46b54d..b3a26b5e9355 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -52,6 +52,10 @@ in
         };
       };
 
+      description = ''
+        Subvolume configuration
+      '';
+
       type = types.attrsOf (types.submodule {
         options = {
           subvolume = mkOption {
