From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fix machinectl typo
Date: Thu, 19 Jun 2014 20:45:57 +0000
Message-ID: <3021.patch.a5a49461d441@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/a5a49461d441055ad4b7d729e88eda1887aaa417
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 87e0dec147c7..e3a5658bf1a5 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -304,7 +304,7 @@ in
 
       preStop =
           ''
-            machinectl poweroff "%i"
+            machinectl poweroff "$INSTANCE"
           '';
 
       restartIfChanged = false;
