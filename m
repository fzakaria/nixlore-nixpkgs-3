From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/types: add types.nonEmptyListOf
Date: Wed, 07 Feb 2018 02:31:47 +0000
Message-ID: <34690.patch.c65e36c9caec@nixpkgs.nixlore.dev>
In-Reply-To: <34690@nixpkgs.nixlore.dev>
References: <34690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34690/commits/c65e36c9caec87873175095f07b052760b42e3ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 88fc90d05970..a334db5c7247 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -256,6 +256,10 @@ rec {
       functor = (defaultFunctor name) // { wrapped = elemType; };
     };
 
+    nonEmptyListOf = elemType: 
+      let list = addCheck (types.listOf elemType) (l: l != []);
+      in list // { description = "non-empty " + list.description; };
+
     attrsOf = elemType: mkOptionType rec {
       name = "attrsOf";
       description = "attribute set of ${elemType.description}s";
