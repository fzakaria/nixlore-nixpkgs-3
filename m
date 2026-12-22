From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/71] ocamlPackages.xmlm: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:58 +0000
Message-ID: <605990.patch.54dc474e1002@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/54dc474e10021ae9e615b71cd825eb0a3311743d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140458.SxyMCxX6pJqvKKJD6LVw42Z1IEFmvWNxmQNP31fYJBk@z>

---
 pkgs/development/ocaml-modules/xmlm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/xmlm/default.nix b/pkgs/development/ocaml-modules/xmlm/default.nix
index 728796b0b90d..d3cb02374f82 100644
--- a/pkgs/development/ocaml-modules/xmlm/default.nix
+++ b/pkgs/development/ocaml-modules/xmlm/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml streaming codec to decode and encode the XML data format";
     homepage = "https://erratique.ch/software/xmlm";
