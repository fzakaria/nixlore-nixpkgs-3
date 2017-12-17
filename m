From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocsigen-i18n: use dontStrip rather than compiling natively
Date: Sun, 17 Dec 2017 14:09:19 +0000
Message-ID: <32758.patch.48a3849e783f@nixpkgs.nixlore.dev>
In-Reply-To: <32758@nixpkgs.nixlore.dev>
References: <32758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32758/commits/48a3849e783fadffc5671b96145649bb4c0237b0
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream releases a makefile which compiles to bytecode, so we should honor that.
---
 pkgs/development/tools/ocaml/ocsigen-i18n/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix b/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix
index 2620267fb6b2..37807b245ff2 100644
--- a/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix
+++ b/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix
@@ -7,9 +7,8 @@ stdenv.mkDerivation rec
 
   buildInputs = with ocamlPackages; [ ocaml findlib ];
 
-  preBuild = ''
-   substituteInPlace Makefile --replace "OCAMLC=ocamlfind ocamlc" "OCAMLC=ocamlfind ocamlopt"
-  '';
+
+  dontStrip = true;
 
   installPhase = ''
     mkdir -p $out/bin
