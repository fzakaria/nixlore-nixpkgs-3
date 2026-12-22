From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/71] ocamlPackages.ptime: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:45 +0000
Message-ID: <605990.patch.056b8d31cb74@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/056b8d31cb74aa36b4e2089891d0d2ffd66d0742
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140445.RwdGuRLMt88XXrrDPgkos8f0W6xSg6NHg95JuUCWIO8@z>

---
 pkgs/development/ocaml-modules/ptime/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ptime/default.nix b/pkgs/development/ocaml-modules/ptime/default.nix
index a29060b191bb..31dec96d4c18 100644
--- a/pkgs/development/ocaml-modules/ptime/default.nix
+++ b/pkgs/development/ocaml-modules/ptime/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "POSIX time for OCaml";
     homepage = "https://erratique.ch/software/ptime";
