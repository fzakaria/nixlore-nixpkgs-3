From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/71] ocamlPackages.afl-persistent: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:08 +0000
Message-ID: <605990.patch.d9f350c6ba56@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/d9f350c6ba56d719dfe8325a207734f3d39cd18b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140408.2S8dS51hyuHwB8vYgoCb3d896ybIVLUWjmrrgQLLxdU@z>

---
 .../ocaml-modules/afl-persistent/default.nix       | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/afl-persistent/default.nix b/pkgs/development/ocaml-modules/afl-persistent/default.nix
index 809a9ecd018e..caf4c9eb2964 100644
--- a/pkgs/development/ocaml-modules/afl-persistent/default.nix
+++ b/pkgs/development/ocaml-modules/afl-persistent/default.nix
@@ -7,15 +7,15 @@
   opaline,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "afl-persistent";
   version = "1.3";
-  name = "ocaml${ocaml.version}-${pname}-${version}";
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
 
   src = fetchFromGitHub {
     owner = "stedolan";
-    repo = "ocaml-${pname}";
-    tag = "v${version}";
+    repo = "ocaml-afl-persistent";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MVSFB2/8NaXmdXPbpULLTMpIv8p+v9GsyI5ytoVu3hs=";
   };
 
@@ -36,16 +36,18 @@ stdenv.mkDerivation rec {
 
   buildPhase = "./build.sh";
   installPhase = ''
-    ${opaline}/bin/opaline -prefix $out -libdir $out/lib/ocaml/${ocaml.version}/site-lib/ ${pname}.install
+    ${opaline}/bin/opaline -prefix $out -libdir $out/lib/ocaml/${ocaml.version}/site-lib/ afl-persistent.install
   '';
 
   doCheck = true;
   checkPhase = "./_build/test && ./_build/test2";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/stedolan/ocaml-afl-persistent";
     description = "Persistent-mode afl-fuzz for ocaml";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
