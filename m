From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ocamlPackages.eliom: do not redundantly set strictDeps
Date: Mon, 21 Dec 2026 14:41:49 +0000
Message-ID: <605566.patch.26c77206f4f5@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/26c77206f4f5518734d15e638c5a2648b91bf460
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144149.8kLz4cnYDyUjFYH9w818d50GAzxBpWtDaMpyyVUFYN0@z>

---
 pkgs/development/ocaml-modules/eliom/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index 1986219f62fe..d9eb196ef169 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -47,8 +47,6 @@ buildDunePackage (finalAttrs: {
     ppx_deriving
   ];
 
-  strictDeps = true;
-
   setupHook = [ ./setup-hook.sh ];
 
   meta = {
