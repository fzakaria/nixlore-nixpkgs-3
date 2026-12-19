From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] ocamlPackages.jsont: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:28 +0000
Message-ID: <604836.patch.e7f02ec9bcb7@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/e7f02ec9bcb7928aa1c2e372a1795db01f3aec2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225228.BE9-BcT1h0gSr0YfA78w_eOgGdfirT7tp_lL5ro5mdg@z>

---
 pkgs/development/ocaml-modules/jsont/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
index 94aacbc11f9f..6c44f4031ab5 100644
--- a/pkgs/development/ocaml-modules/jsont/default.nix
+++ b/pkgs/development/ocaml-modules/jsont/default.nix
@@ -50,6 +50,8 @@ buildTopkgPackage rec {
     runHook postBuild
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Declarative JSON data manipulation";
     longDescription = ''
