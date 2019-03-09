From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] pkgs/top-level/config.nix: use `lazyAttrsOf` for `mkOverrides`
Date: Sat, 09 Mar 2019 14:42:13 +0000
Message-ID: <57123.patch.bc61a1b6695a@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/bc61a1b6695a46c3844fd1946a72237826ad23be
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 60d1538d07e1..d8b39791a758 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -27,7 +27,7 @@ let
   });
 
   mkOverrides = args: mkMassRebuild ({
-    type = types.functionTo (types.attrsOf (types.uniq types.unspecified));
+    type = types.functionTo (types.lazyAttrsOf (types.uniq types.unspecified));
     default = super: {};
   } // args);
 
