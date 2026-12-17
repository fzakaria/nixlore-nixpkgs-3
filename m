From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq.rocqPackages.vcfloat: fix `sourceRoot` eval
Date: Thu, 17 Dec 2026 22:24:28 +0000
Message-ID: <603974.patch.0487d3bb2e42@nixpkgs.nixlore.dev>
In-Reply-To: <603974@nixpkgs.nixlore.dev>
References: <603974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603974/commits/0487d3bb2e42180134f62d7d2ed2470b8f977179
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix eval --impure --expr 'with import ./. {}; coq.rocqPackages.vcfloat.sourceRoot or "NONE"'
evaluation warning: 'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries
error:
       … while evaluating the attribute 'rocqPackages.vcfloat.sourceRoot'
         at «string»:1:21:
            1| with import ./. {}; coq.rocqPackages.vcfloat.sourceRoot or "NONE"
             |                     ^

       … from the definition of 'rocqPackages.vcfloat.sourceRoot'
         at pkgs/development/rocq-modules/vcfloat/default.nix:17:5:
           16|     inherit version;
           17|     sourceRoot = "${self.src.name}/vcfloat";
             |     ^
           18|     postPatch = ''

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a string: ""
```
---
 pkgs/development/rocq-modules/vcfloat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/vcfloat/default.nix b/pkgs/development/rocq-modules/vcfloat/default.nix
index 0778af7781a8..8c577daeab51 100644
--- a/pkgs/development/rocq-modules/vcfloat/default.nix
+++ b/pkgs/development/rocq-modules/vcfloat/default.nix
@@ -14,7 +14,7 @@ let
     pname = "vcfloat";
     owner = "VeriNum";
     inherit version;
-    sourceRoot = "${self.src.name}/vcfloat";
+    sourceRoot = "${self.src.name or "BROKEN"}/vcfloat";
     postPatch = ''
       coq_makefile -o Makefile -f _CoqProject *.v
     '';
