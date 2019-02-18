From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib: optionAttrSetToDocList: warn instead of throwing on options without descriptions
Date: Mon, 18 Feb 2019 22:36:42 +0000
Message-ID: <56020.patch.a53b3ba09115@nixpkgs.nixlore.dev>
In-Reply-To: <56020@nixpkgs.nixlore.dev>
References: <56020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020/commits/a53b3ba091153de98b76e42d4a90607179bf64bf
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For convenience, it's not like not having a description is deadly or something.
---
 lib/options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 5cea99067aab..d46dec6e41ca 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -141,7 +141,7 @@ rec {
         docOption = rec {
           loc = opt.loc;
           name = showOption opt.loc;
-          description = opt.description or (throw "Option `${name}' has no description.");
+          description = opt.description or (lib.warn "Option `${name}' has no description." "This option has no description.");
           declarations = filter (x: x != unknownModule) opt.declarations;
           internal = opt.internal or false;
           visible = opt.visible or true;
