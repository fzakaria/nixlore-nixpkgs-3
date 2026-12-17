From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq.rocqPackages.metalib: fix `sourceRoot` eval
Date: Thu, 17 Dec 2026 22:12:46 +0000
Message-ID: <603966.patch.128f6f2d2028@nixpkgs.nixlore.dev>
In-Reply-To: <603966@nixpkgs.nixlore.dev>
References: <603966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603966/commits/128f6f2d20285097f0404af52b7e243d7f8cd24c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix eval --impure --expr 'with import ./. {}; coq.rocqPackages.metalib.sourceRoot or "NONE"'
evaluation warning: 'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries
error:
       … while evaluating the attribute 'rocqPackages.metalib.sourceRoot'
         at «string»:1:21:
            1| with import ./. {}; coq.rocqPackages.metalib.sourceRoot or "NONE"
             |                     ^

       … from the definition of 'rocqPackages.metalib.sourceRoot'
         at pkgs/development/rocq-modules/metalib/default.nix:34:5:
           33|   (oldAttrs: {
           34|     sourceRoot = "${oldAttrs.src.name}/Metalib";
             |     ^
           35|   })

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a string: ""
```
---
 pkgs/development/rocq-modules/metalib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/metalib/default.nix b/pkgs/development/rocq-modules/metalib/default.nix
index 2ffa68716a94..b73dd4816e80 100644
--- a/pkgs/development/rocq-modules/metalib/default.nix
+++ b/pkgs/development/rocq-modules/metalib/default.nix
@@ -31,5 +31,5 @@
   };
 }).overrideAttrs
   (oldAttrs: {
-    sourceRoot = "${oldAttrs.src.name}/Metalib";
+    sourceRoot = "${oldAttrs.src.name or "BROKEN"}/Metalib";
   })
