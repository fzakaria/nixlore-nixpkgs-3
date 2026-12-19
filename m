From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/33] ocamlPackages.note: enable strictDeps, structuredAttrs
Date: Sat, 19 Dec 2026 22:52:18 +0000
Message-ID: <604836.patch.5ed488d632b8@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/5ed488d632b8927c0714e523a35413c6da05b835
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225218.gV2bbLaK07Ucf7KsMqF67AXRZnf90h7u2Y85tUged5g@z>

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
