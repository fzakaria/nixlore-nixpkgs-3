From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] improve wording:
Date: Thu, 14 Mar 2013 17:22:09 +0000
Message-ID: <382.patch.32db2ea8fbb8@nixpkgs.nixlore.dev>
In-Reply-To: <382@nixpkgs.nixlore.dev>
References: <382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382/commits/32db2ea8fbb8f7ecc0d3c04a5177b12ea6e6727e
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has bad type could be missleading. Eg if you want "a" or "b" "c" often
is considered having the same (good) type: String.
Thus replace it by the wording "does not pass the check function" -
which also indicates where to look at.

I also think that adding the name makes the error easier to read.

Same about ensureDefaultType: It runs the check function, so
checkDefault is much easier to understand
---
 pkgs/lib/options.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/lib/options.nix b/pkgs/lib/options.nix
index fcdaa536bef4..ded8db7b5231 100644
--- a/pkgs/lib/options.nix
+++ b/pkgs/lib/options.nix
@@ -64,18 +64,18 @@ rec {
               if all opt.check list then
                 opt.merge list
               else
-                throw "One of the definitions has a bad type.";
+                throw "${name} has one value not passing the check function.";
           }
         else opt;
 
-      ensureDefaultType = opt:
+      checkDefault = opt:
         if opt ? check && opt ? default then
           opt // {
             default =
               if opt.check opt.default then
                 opt.default
               else
-                throw "The default value has a bad type.";
+                throw "The default value of ${name} doesn't pass the check function.";
           }
         else opt;
 
@@ -125,7 +125,7 @@ rec {
 
         # override settings
         ensureMergeInputType
-        ensureDefaultType
+        checkDefault
         handleOptionSets
       ];
 
