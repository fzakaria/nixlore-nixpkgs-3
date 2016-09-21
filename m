From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.options: automatically generate example if default is a bool
Date: Wed, 21 Sep 2016 16:07:27 +0000
Message-ID: <18816.patch.d592d90fda41@nixpkgs.nixlore.dev>
In-Reply-To: <18816@nixpkgs.nixlore.dev>
References: <18816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18816/commits/d592d90fda41fc585f51e55677c1647f68404b3c
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to check if !default is valid, otherwise
mkOption {
  type = types.enum [ false "x" ];
  default = false;
}
would yield
example = true;
---
 lib/options.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index c5aac7601e62..1ee7c705c30d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -102,6 +102,8 @@ rec {
           if opt ? example then { example = scrubOptionValue opt.example; }
           else if opt.type == lib.types.bool then
             { example = !docOptionDefault.default or false; }
+          else if opt ? type && isBool (docOptionDefault.default or null) && opt.type.check (!docOptionDefault.default) then
+            { example = !docOptionDefault.default or false; }
           else { };
 
         subOptions =
