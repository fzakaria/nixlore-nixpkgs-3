From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-top: 1.1.4 -> 1.1.5
Date: Wed, 27 Jun 2018 18:31:30 +0000
Message-ID: <42664.patch.efc944a7411f@nixpkgs.nixlore.dev>
In-Reply-To: <42664@nixpkgs.nixlore.dev>
References: <42664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42664/commits/efc944a7411f34f8b339791f7e9d83fe297bd0df
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocaml-top/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocaml-top/default.nix b/pkgs/development/tools/ocaml/ocaml-top/default.nix
index e7d8b163420c..744a136c9ef2 100644
--- a/pkgs/development/tools/ocaml/ocaml-top/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-top/default.nix
@@ -2,11 +2,12 @@
 , ocamlPackages
 , jbuilder }:
 
-stdenv.mkDerivation {
-  name = "ocaml-top-1.1.4";
+stdenv.mkDerivation rec {
+  version = "1.1.5";
+  name = "ocaml-top-${version}";
   src = fetchzip {
-    url = https://github.com/OCamlPro/ocaml-top/archive/1.1.4.tar.gz;
-    sha256 = "1lmzjmnzsg8xdz0q5nm95zclihi9z80kzsalapg0s9wq0id8qm4j";
+    url = "https://github.com/OCamlPro/ocaml-top/archive/${version}.tar.gz";
+    sha256 = "1d4i6aanrafgrgk4mh154k6lkwk0b6mh66rykz33awlf5pfqd8yv";
   };
 
   buildInputs = [ ncurses jbuilder ]
