From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] typo in update.nix
Date: Fri, 16 Dec 2016 15:42:18 +0000
Message-ID: <21208.patch.50e4e095445c@nixpkgs.nixlore.dev>
In-Reply-To: <21208@nixpkgs.nixlore.dev>
References: <21208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21208/commits/50e4e095445cd25989ded8e3d286729dcd234a0d
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/update.nix b/update.nix
index a914a4028c54..e8028abae065 100755
--- a/update.nix
+++ b/update.nix
@@ -16,7 +16,7 @@ let
             result = builtins.tryEval (
               if pkgs.lib.isDerivation pkg && cond name pkg
                 then [(return name pkg)]
-              else if pkg.recurseForFerivations or false || pkg.recureseForRelease or false
+              else if pkg.recurseForDerivations or false || pkg.recurseForRelease or false
                 then packagesWith cond return pkg
               else []
             );
