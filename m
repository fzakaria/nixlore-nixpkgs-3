From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/71] ocamlPackages.mtime: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:34 +0000
Message-ID: <605990.patch.6517eac0d2e4@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/6517eac0d2e4d285deadcae9d5885b2957e5e083
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140434.StZZUkGxBIyjjH-P8XsIoIJ84VZH7yGfcS7z_cW1GJc@z>

---
 pkgs/development/ocaml-modules/mtime/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/mtime/default.nix b/pkgs/development/ocaml-modules/mtime/default.nix
index e018c74a2c7b..dbd933b4ca1d 100644
--- a/pkgs/development/ocaml-modules/mtime/default.nix
+++ b/pkgs/development/ocaml-modules/mtime/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Monotonic wall-clock time for OCaml";
     homepage = "https://erratique.ch/software/mtime";
