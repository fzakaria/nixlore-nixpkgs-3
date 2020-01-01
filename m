From: "Wei Tang" <hi@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change types.attrs to recursively merge
Date: Wed, 01 Jan 2020 01:10:33 +0000
Message-ID: <76760.patch.5aa36435d4e0@nixpkgs.nixlore.dev>
In-Reply-To: <76760@nixpkgs.nixlore.dev>
References: <76760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76760/commits/5aa36435d4e08ed870da8b9857435e6e05235798
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5e9a28ac4f0a..a4a5527e2a2f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -224,7 +224,7 @@ rec {
       name = "attrs";
       description = "attribute set";
       check = isAttrs;
-      merge = loc: foldl' (res: def: mergeAttrs res def.value) {};
+      merge = lib.recursiveUpdate;
     };
 
     # derivation is a reserved keyword.
