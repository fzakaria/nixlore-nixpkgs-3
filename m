From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: export option location in `optionAttrSetToDocList`
Date: Mon, 12 Feb 2018 00:53:46 +0000
Message-ID: <34866.patch.a3a8c1f54d87@nixpkgs.nixlore.dev>
In-Reply-To: <34866@nixpkgs.nixlore.dev>
References: <34866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34866/commits/a3a8c1f54d87cd9645eadb7dce441c7a29ccaa0f
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/options.nix b/lib/options.nix
index e10c86dd5064..9446eca36778 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -85,6 +85,7 @@ rec {
     concatMap (opt:
       let
         docOption = rec {
+          loc = opt.loc;
           name = showOption opt.loc;
           description = opt.description or (throw "Option `${name}' has no description.");
           declarations = filter (x: x != unknownModule) opt.declarations;
