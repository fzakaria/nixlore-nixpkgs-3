From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] always merge functions "merge" and "check" if type defines them
Date: Thu, 14 Mar 2013 17:22:10 +0000
Message-ID: <382.patch.f4c2c02ab263@nixpkgs.nixlore.dev>
In-Reply-To: <382@nixpkgs.nixlore.dev>
References: <382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382/commits/f4c2c02ab2634ab2ee1983ac907216feb2e403b8
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/lib/options.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/lib/options.nix b/pkgs/lib/options.nix
index ded8db7b5231..0a25431d74ec 100644
--- a/pkgs/lib/options.nix
+++ b/pkgs/lib/options.nix
@@ -48,12 +48,7 @@ rec {
       };
 
       functionsFromType = opt:
-        if decl ? type && decl.type ? merge then
-          opt
-          // optionalAttrs (decl.type ? merge) { inherit (decl.type) merge; }
-          // optionalAttrs (decl.type ? check) { inherit (decl.type) check; }
-        else
-          opt;
+        opt // (builtins.intersectAttrs { merge = 1; check = 1; } (decl.type or {}));
 
       addDeclaration = opt: opt // decl;
 
