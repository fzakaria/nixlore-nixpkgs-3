From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] Clean up the rendering
Date: Sat, 15 Jul 2017 03:18:35 +0000
Message-ID: <27394.patch.bf956a0537e3@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/bf956a0537e373f6332ded5dc3e99f5e544edc7c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index bcd723675177..95bddda63f3a 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -52,7 +52,7 @@ let
                   else param.type)
           (params ++ [return]);
 
-      typeDocbook = if type == false then ""
+      typeDocbook = if type == "" then ""
         else ''
         <literal>${type}</literal>
         '';
@@ -174,6 +174,8 @@ pkgs.stdenv.mkDerivation {
   xsltFlags = ''
     --param section.autolabel 1
     --param section.label.includes.component.label 1
+    --param refentry.generate.name 0
+    --param refentry.generate.title 1
     --param html.stylesheet 'style.css'
     --param xref.with.number.and.title 1
     --param toc.section.depth 3
