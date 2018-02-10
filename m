From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: make use of visible variable in doRename
Date: Sat, 10 Feb 2018 09:33:45 +0000
Message-ID: <34805.patch.a7ed44ccadfc@nixpkgs.nixlore.dev>
In-Reply-To: <34805@nixpkgs.nixlore.dev>
References: <34805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34805/commits/a7ed44ccadfcf1bd54d0197fbc87b6c1b0bcef7b
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `visible` variable was not hooked up previously. It is used to
determine whether the renamed option should be shown in the
documentation.
---
 lib/modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 654c4c588de6..019f11d11bc0 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -664,6 +664,7 @@ rec {
     in
       { config, options, ... }:
       { options = setAttrByPath from (mkOption {
+          inherit visible;
           description = "Alias of <option>${showOption to}</option>.";
           apply = x: use (toOf config);
         });
