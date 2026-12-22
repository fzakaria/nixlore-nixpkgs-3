From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/71] ocamlPackages.note: enable strictDeps, structuredAttrs
Date: Tue, 22 Dec 2026 14:05:11 +0000
Message-ID: <605990.patch.e39f2f46a477@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/e39f2f46a477e9cbe95604e1097606c99862c0f0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140511.uBcHMgsKu-ne-hoehxcAGSp_g799Ixe_6PgOFAJJVBQ@z>

---
 pkgs/development/ocaml-modules/note/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/note/default.nix b/pkgs/development/ocaml-modules/note/default.nix
index deb123302077..e86b6cf5b2e0 100644
--- a/pkgs/development/ocaml-modules/note/default.nix
+++ b/pkgs/development/ocaml-modules/note/default.nix
@@ -16,16 +16,21 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://erratique.ch/software/note/releases/note-${finalAttrs.version}.tbz";
     hash = "sha256-ZZOvCnyz7UWzFtGFI1uC0ZApzyylgZYM/HYIXGVXY2k=";
   };
-  buildInputs = [
+  nativeBuildInputs = [
     ocaml
     findlib
     ocamlbuild
+  ];
+  buildInputs = [
     topkg
   ];
   inherit (topkg) buildPhase installPhase;
 
   propagatedBuildInputs = [ brr ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/note";
     description = "OCaml module for functional reactive programming";
