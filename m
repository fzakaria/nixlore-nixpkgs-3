From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/71] ocamlPackages.uchar: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:52 +0000
Message-ID: <605990.patch.f47f66a6881a@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/f47f66a6881ab839c2eaeb3512b1973ff10dc7a1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140452.xpFa6TfVPF8cg4csk3YqgMaD17Iyhc2TrtiYe-czYG8@z>

---
 pkgs/development/ocaml-modules/uchar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/uchar/default.nix b/pkgs/development/ocaml-modules/uchar/default.nix
index 645532447de6..95d0cd32c639 100644
--- a/pkgs/development/ocaml-modules/uchar/default.nix
+++ b/pkgs/development/ocaml-modules/uchar/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = "${opaline}/bin/opaline -libdir $OCAMLFIND_DESTDIR";
   configurePlatforms = [ ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Compatibility library for OCaml’s Uchar module";
     inherit (ocaml.meta) platforms license;
