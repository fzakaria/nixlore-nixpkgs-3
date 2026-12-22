From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/71] ocamlPackages.frama-c: enable structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 14:04:22 +0000
Message-ID: <605990.patch.8402a79b0066@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/8402a79b0066f9a5c48c589c09b2dc51e1ceb610
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
