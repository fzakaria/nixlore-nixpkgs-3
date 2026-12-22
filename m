From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/71] ocamlPackages.uucp: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:05:18 +0000
Message-ID: <605990.patch.7dbed80c9306@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/7dbed80c930680f35e306f88cbd9305af2447291
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140518.iczhoMccHruLOSsVNdL-TGgr4CVhbRptwJfppWhUygs@z>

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
