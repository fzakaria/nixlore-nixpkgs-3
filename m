From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] ocamlPackages.ocaml-solo5.tests: do not redundantly set structuredAttrs
Date: Mon, 21 Dec 2026 14:41:52 +0000
Message-ID: <605566.patch.ad3594902c45@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/ad3594902c4545a9fa6187624982f99a43417ded
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-solo5/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
index 9cdc8112a426..44ab479875a1 100644
--- a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
@@ -113,8 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
               inherit (finalAttrs) version src;
               sourceRoot = "${finalAttrs.src.name}/example";
 
-              __structuredAttrs = true;
-
               nativeBuildInputs = [ finalAttrs.finalPackage ];
 
               buildInputs = [ fmt ];
