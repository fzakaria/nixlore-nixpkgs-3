From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/71] ocamlPackages.camlpdf: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:11 +0000
Message-ID: <605990.patch.e673fc75d05c@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/e673fc75d05cd04c681abd68d9153d445e3aa446
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140411.7ycOhPzIHYduyGeYrTbsVw0uBU-HB0e1TIuIA95-0ZA@z>

---
 pkgs/development/ocaml-modules/camlpdf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/camlpdf/default.nix b/pkgs/development/ocaml-modules/camlpdf/default.nix
index 5944a59c2484..66a861e47703 100644
--- a/pkgs/development/ocaml-modules/camlpdf/default.nix
+++ b/pkgs/development/ocaml-modules/camlpdf/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml library for reading, writing and modifying PDF files";
     homepage = "https://github.com/johnwhitington/camlpdf";
