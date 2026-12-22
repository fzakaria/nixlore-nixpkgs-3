From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/71] ocamlPackages.uucd: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:53 +0000
Message-ID: <605990.patch.c24f2507d5dc@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/c24f2507d5dc73ee3ee96facfe4c85eeaf1319bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uucd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/uucd/default.nix b/pkgs/development/ocaml-modules/uucd/default.nix
index 1711c0505fc7..aed236cfec5d 100644
--- a/pkgs/development/ocaml-modules/uucd/default.nix
+++ b/pkgs/development/ocaml-modules/uucd/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = [ xmlm ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml module to decode the data of the Unicode character database from its XML representation";
     homepage = webpage;
