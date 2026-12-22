From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/71] ocamlPackages.frama-c: enable structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 14:04:22 +0000
Message-ID: <605990.patch.a1f73bbeae2c@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/a1f73bbeae2c7cb2dfe71008df81ace93d7004e5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140422.6u0qbZG5SM5gUzxnd5ybFTjXp3LRROl-pbxrH0LT4iY@z>

---
 pkgs/development/ocaml-modules/frama-c/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/frama-c/default.nix b/pkgs/development/ocaml-modules/frama-c/default.nix
index 1abc2728e118..69b94be2da86 100644
--- a/pkgs/development/ocaml-modules/frama-c/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c/default.nix
@@ -46,4 +46,7 @@ stdenv.mkDerivation {
     done
     runHook postInstall
   '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
 }
