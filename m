From: "Victor SENE" <victor@sene.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change type poolConfig in lines
Date: Tue, 09 Oct 2018 06:55:35 +0000
Message-ID: <48094.patch.d2e50b10685e@nixpkgs.nixlore.dev>
In-Reply-To: <48094@nixpkgs.nixlore.dev>
References: <48094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48094/commits/d2e50b10685e4f851ec822624c752e0defbb3557
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index aff543f1e37c..db4c8e1a3d85 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -115,7 +115,7 @@ in {
     };
 
     poolConfig = mkOption {
-      type = types.str;
+      type = types.lines;
       default = ''
         pm = dynamic
         pm.max_children = 32
