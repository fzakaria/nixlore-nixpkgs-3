From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.ocaml_pcre: change name from ocaml-ocaml-pcre to ocaml-pcre
Date: Sat, 22 Oct 2016 09:34:35 +0000
Message-ID: <19765.patch.51e0173c284a@nixpkgs.nixlore.dev>
In-Reply-To: <19765@nixpkgs.nixlore.dev>
References: <19765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19765/commits/51e0173c284aecc857fd81533df36e541ae66f08
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old name was confusing some dependencies when searching for dllpcrestubs.so
---
 pkgs/development/ocaml-modules/pcre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index dd152262ca79..d2e0e0aa7278 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -1,7 +1,7 @@
 {stdenv, buildOcaml, fetchurl, pcre, ocaml, findlib}:
 
 buildOcaml {
-  name = "ocaml-pcre";
+  name = "pcre";
   version = "7.1.1";
 
   src = fetchurl {
