From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ocamlPackages.pyml: do not redundantly set strictDeps, structuredAttrs
Date: Mon, 21 Dec 2026 14:41:47 +0000
Message-ID: <605566.patch.22ac8f00e0e4@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/22ac8f00e0e4911c3b25e8bfbf09d592f33de834
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144147.6K0DZJYPoL6a4fd6L6Dt4cZs6iPomjVY350sAwY80Rg@z>

---
 pkgs/development/ocaml-modules/pyml/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
index 29cd59bbb01c..d8e5f3356787 100644
--- a/pkgs/development/ocaml-modules/pyml/default.nix
+++ b/pkgs/development/ocaml-modules/pyml/default.nix
@@ -32,9 +32,6 @@ buildDunePackage (finalAttrs: {
     python3.pkgs.ipython
   ];
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   doCheck = true;
 
   meta = {
