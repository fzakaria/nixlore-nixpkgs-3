From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] ocamlPackages.uucp: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:40 +0000
Message-ID: <604836.patch.14ff394c6fb1@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/14ff394c6fb144e3fa6efa8f47f029a469f97aa4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225240.o3WKpUToVgNu560SBdsTXPzenXUESa4Btr6VJ9dF9TQ@z>

---
 pkgs/development/ocaml-modules/uucp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
index 4b56214af337..8d3cfb581ecc 100644
--- a/pkgs/development/ocaml-modules/uucp/default.nix
+++ b/pkgs/development/ocaml-modules/uucp/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   checkInputs = [ uucd ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml library providing efficient access to a selection of character properties of the Unicode character database";
     homepage = "https://erratique.ch/software/uucp";
