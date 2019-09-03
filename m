From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/81] delete index from the doc-support
Date: Tue, 03 Sep 2019 17:42:08 +0000
Message-ID: <68020.patch.1719210675fb@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/1719210675fbc0d558e9a0484b467efc438f35a9
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 4f0525a0c171..5b811b6ff076 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -41,8 +41,6 @@ let
     rev = "c468634165ecace8281f487a8f0e301a6880473b";
     sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
   };
-
-  index =
 in pkgs.runCommand "doc-support" {}
 ''
   mkdir result
@@ -62,7 +60,6 @@ in pkgs.runCommand "doc-support" {}
 
     ln -s ${./search.js} ./search.js
     ln -s ${elasticlunr} ./elasticlunr
-    ln -s ${index} ./index.json
 
     echo -n "${version}" > ./version
   )
