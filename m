From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/71] ocamlPackages.tsdl: enable structuredAttrs, use --replace-fail
Date: Tue, 22 Dec 2026 14:04:51 +0000
Message-ID: <605990.patch.7f0032eaa7ee@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/7f0032eaa7ee4a135409f496efd527a4c8adb3ba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140451.EminAbJm6osZV1qUGdE7RwoHjC5gL0alhirxraXc3uo@z>

---
 pkgs/development/ocaml-modules/tsdl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/tsdl/default.nix b/pkgs/development/ocaml-modules/tsdl/default.nix
index fcef54a3e94f..339d37deee5a 100644
--- a/pkgs/development/ocaml-modules/tsdl/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl/default.nix
@@ -50,11 +50,13 @@ stdenv.mkDerivation {
     # compile directly into a native binary, even if it's just a
     # temporary build product.
     substituteInPlace myocamlbuild.ml \
-      --replace ".byte" ".native"
+      --replace-fail ".byte" ".native"
   '';
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = webpage;
     description = "Thin bindings to the cross-platform SDL library";
