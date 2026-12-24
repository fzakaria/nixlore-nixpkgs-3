From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 24 Dec 2026 10:41:59 +0000
Message-ID: <606850.patch.ab0e7784e6f0@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/ab0e7784e6f097b2730a628679756bac8d1f4a68
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 105 ++++++++++--------
 1 file changed, 56 insertions(+), 49 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 49534f074803..697ae29ec61f 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -356,14 +356,14 @@
     };
     comment = buildGrammar {
       language = "comment";
-      version = "0.0.0+rev=66272d2";
+      version = "0.0.0+rev=8694b20";
       src = fetchFromGitHub {
-        owner = "stsewd";
+        owner = "tree-sitter-grammars";
         repo = "tree-sitter-comment";
-        rev = "66272d2b6c73fb61157541b69dd0a7ce7b42a5ad";
-        hash = "sha256-ky+P22s2/fuhriTF4GVQquWaiMs6ZktxDibzKs/I+ao=";
+        rev = "8694b207ae3beffbb56b41d476396112551505f4";
+        hash = "sha256-JAIaxxfJ9stqFztWZ6yBK6LMog/wH1NDUPOrl8cPXyI=";
       };
-      meta.homepage = "https://github.com/stsewd/tree-sitter-comment";
+      meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-comment";
     };
     commonlisp = buildGrammar {
       language = "commonlisp";
@@ -667,12 +667,12 @@
     };
     elixir = buildGrammar {
       language = "elixir";
-      version = "0.0.0+rev=2dbaf8f";
+      version = "0.0.0+rev=8361af6";
       src = fetchFromGitHub {
         owner = "elixir-lang";
         repo = "tree-sitter-elixir";
-        rev = "2dbaf8faffd060ae5adf5d7bddcdcd66597b7093";
-        hash = "sha256-IXE6vqJA+1fz4JuasEefUDXlGzW9hOC5Rl6sq7k70uk=";
+        rev = "8361af680e6a25bd0cf2467f9134e452592fe841";
+        hash = "sha256-LDMQvjsbu5ZJ+j9amNtDVpaCe7sU7U/UaTgBzvQ0tes=";
       };
       meta.homepage = "https://github.com/elixir-lang/tree-sitter-elixir";
     };
@@ -1013,11 +1013,11 @@
     };
     glimmer_typescript = buildGrammar {
       language = "glimmer_typescript";
-      version = "0.0.0+rev=d4485f6";
+      version = "0.0.0+rev=v0.3.1";
       src = fetchFromGitHub {
         owner = "ember-tooling";
         repo = "tree-sitter-glimmer-typescript";
-        rev = "d4485f6d69392428cd8bbb4cbc035ddea5520ad5";
+        tag = "v0.3.1";
         hash = "sha256-/Iy+nWYtiSXhwZBL1RD1eqYFyTvA0M4MxC3DCzDZVsw=";
       };
       passthru.requires = [
@@ -1152,15 +1152,14 @@
     };
     graphql = buildGrammar {
       language = "graphql";
-      version = "0.0.0+rev=5e66e96";
+      version = "0.0.0+rev=b1d368c";
       src = fetchFromGitHub {
-        owner = "bkegley";
+        owner = "joowani";
         repo = "tree-sitter-graphql";
-        rev = "5e66e961eee421786bdda8495ed1db045e06b5fe";
-        hash = "sha256-NvE9Rpdp4sALqKSRWJpqxwl6obmqnIIdvrL1nK5peXc=";
+        rev = "b1d368c339806d971818a4ca2099763a6c561f56";
+        hash = "sha256-mKvA8SHjsvNwkb4GEgCSKCERy40HW728wwTwtxqboFw=";
       };
-      generate = true;
-      meta.homepage = "https://github.com/bkegley/tree-sitter-graphql";
+      meta.homepage = "https://github.com/joowani/tree-sitter-graphql";
     };
     gren = buildGrammar {
       language = "gren";
@@ -1589,13 +1588,14 @@
     };
     julia = buildGrammar {
       language = "julia";
-      version = "0.0.0+rev=9b92fdd";
+      version = "0.0.0+rev=31529b0";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-julia";
-        rev = "9b92fddcedb55003b32601238653b121bc46f544";
-        hash = "sha256-VvZHh2JpQ7s9djH13IZFvLYzlsb0+fT8PNnmXGue0iA=";
+        rev = "31529b006385d81b3860c342cfee39764d7d0be1";
+        hash = "sha256-bJu9ibsGCb+ssfuFIVNfyw2tXikyXGOhuIv/R6bQqzM=";
       };
+      generate = true;
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-julia";
     };
     just = buildGrammar {
@@ -1720,6 +1720,17 @@
       generate = true;
       meta.homepage = "https://github.com/latex-lsp/tree-sitter-latex";
     };
+    lean = buildGrammar {
+      language = "lean";
+      version = "0.0.0+rev=06f4927";
+      src = fetchFromGitHub {
+        owner = "tree-sitter-grammars";
+        repo = "tree-sitter-lean";
+        rev = "06f4927650edd3e0794fda28f659537fdfd3a2b5";
+        hash = "sha256-JjQ6UATMfDdiso0VNX+GoXTf4k8kxc011+oCHrbI+aY=";
+      };
+      meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-lean";
+    };
     ledger = buildGrammar {
       language = "ledger";
       version = "0.0.0+rev=d5f3973";
@@ -1928,12 +1939,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=79ca0a3";
+      version = "0.0.0+rev=883387b";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "79ca0a377ddcdd48d512612e87ea6e654a74bf0c";
-        hash = "sha256-i5hDQgr/Uph+p2Uv1HBDWh17yGbakORmN1MoE9Dqkc4=";
+        rev = "883387b78a17aa5c259753a4bcf78ad26ebe1fae";
+        hash = "sha256-d5sJ3AEdzT9mVowxvs7QgPPG6rllasJyFqik0uUrAw4=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2234,12 +2245,12 @@
     };
     pod = buildGrammar {
       language = "pod";
-      version = "0.0.0+rev=ffbd7f3";
+      version = "0.0.0+rev=554dfca";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-pod";
-        rev = "ffbd7f3b7b68edaaa0532898953c627355cb1a1a";
-        hash = "sha256-5EHA3hPyrfana+g3kxqnKUwT2jUiVNb8fy07RWwp1/A=";
+        rev = "554dfcab10cc5864053e2fc1e7893d8e8d3dc9b3";
+        hash = "sha256-gd4ZmEzmFfCAohd9oPEfctnjUqCKY6Z/ujczDjlVBXA=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-pod";
@@ -2735,18 +2746,14 @@
     };
     scss = buildGrammar {
       language = "scss";
-      version = "0.0.0+rev=c478c68";
+      version = "0.0.0+rev=db0072f";
       src = fetchFromGitHub {
-        owner = "serenadeai";
+        owner = "simeonoff";
         repo = "tree-sitter-scss";
-        rev = "c478c6868648eff49eb04a4df90d703dc45b312a";
-        hash = "sha256-BFtMT6eccBWUyq6b8UXRAbB1R1XD3CrrFf1DM3aUI5c=";
+        rev = "db0072fc9af1a2b488b646b4e6360e96541f495d";
+        hash = "sha256-098v3IX4z49xK7dmZ0i+xSZc6xhkhai3iOUE8Ujk0jc=";
       };
-      generate = true;
-      passthru.requires = [
-        "css"
-      ];
-      meta.homepage = "https://github.com/serenadeai/tree-sitter-scss";
+      meta.homepage = "https://github.com/simeonoff/tree-sitter-scss";
     };
     sflog = buildGrammar {
       language = "sflog";
@@ -3065,12 +3072,12 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=2cb57bd";
+      version = "0.0.0+rev=b9b112a";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "2cb57bd63138f79f9c96ba59f7ac168c44550500";
-        hash = "sha256-ltZS+oQGloLFA8BplPmPbtAs6cWoqDNFuAp8pqcO/oU=";
+        rev = "b9b112a3035ad764ffae07b9b66fefd63e08fb3f";
+        hash = "sha256-mmlQFVSExtvMBAez/VpZHiyIlak8Cz2PEkmI4ya8+9w=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
@@ -3132,12 +3139,12 @@
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=2121fb0";
+      version = "0.0.0+rev=14b3c84";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "2121fb047a93c1778d5786a4bf4107780839e1c5";
-        hash = "sha256-rwbAzH8BeDO46EJT0Dd54mNccHSJcEEf0gd+rvebc88=";
+        rev = "14b3c846ca3a48df7c6f56be9b72bba3f855e86f";
+        hash = "sha256-onTfjOB5ruC0Ur7H4WAf/bMrCkRZlqkds9FxWNkeENk=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
@@ -3352,12 +3359,12 @@
     };
     unison = buildGrammar {
       language = "unison";
-      version = "0.0.0+rev=bd38522";
+      version = "0.0.0+rev=b083754";
       src = fetchFromGitHub {
         owner = "kylegoetz";
         repo = "tree-sitter-unison";
-        rev = "bd385224a50baa039d0390fc749be0a0a3071b75";
-        hash = "sha256-e4N12UsSnFvhYQjtltyfFpxERcI4dyQapggf4w7WTNM=";
+        rev = "b08375429ed3a226fd9ed2376c59960bfd3d70b5";
+        hash = "sha256-qIS81G9IP8bN2P7mIdhhCjGmlam0WGhm0DkVeXnc0nc=";
       };
       meta.homepage = "https://github.com/kylegoetz/tree-sitter-unison";
     };
@@ -3442,12 +3449,12 @@
     };
     vim = buildGrammar {
       language = "vim";
-      version = "0.0.0+rev=039c8d0";
+      version = "0.0.0+rev=70521bc";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-vim";
-        rev = "039c8d0aa1deae00ddeb0374dd70bcc0ec56938d";
-        hash = "sha256-i+CfSWLRXhR2g98cGlfW4iRhNb3nt8O+WJ1Bjf2tnEM=";
+        rev = "70521bc96d5f09e7ac80effe0d563f45b68cdcfc";
+        hash = "sha256-E01x22Vkbn5jeo7+PohPD4JOOCGhZQYQOZqlQou7nns=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-vim";
     };
@@ -4167,6 +4174,9 @@
     latex = buildQueries {
       language = "latex";
     };
+    lean = buildQueries {
+      language = "lean";
+    };
     ledger = buildQueries {
       language = "ledger";
     };
@@ -4460,9 +4470,6 @@
     };
     scss = buildQueries {
       language = "scss";
-      requires = [
-        "css"
-      ];
     };
     sflog = buildQueries {
       language = "sflog";
