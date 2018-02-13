From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-install: supply extra flags for building system root
Date: Tue, 13 Feb 2018 13:34:39 +0000
Message-ID: <34930.patch.9d042162db1a@nixpkgs.nixlore.dev>
In-Reply-To: <34930@nixpkgs.nixlore.dev>
References: <34930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34930/commits/9d042162db1af8060cb3f3dd1fb74251a4ddf134
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index e8d711c2038e..37c4f5c2ecfc 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -163,7 +163,7 @@ mkfifo $system_closure
 
 if [ -z "$closure" ]; then
     expr="(import <nixpkgs/nixos> {}).system"
-    system_root="$(nix-build -E "$expr")"
+    system_root="$(nix-build "${extraBuildFlags[@]}" -E "$expr")"
     system_closure="$(closure "$expr")"
 else
     system_root=$closure
