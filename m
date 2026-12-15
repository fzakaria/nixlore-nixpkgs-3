From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.dream:_1.0.0._=E2=86=92_2.0.0?=
Date: Tue, 15 Dec 2026 12:22:10 +0000
Message-ID: <602745.patch.e51eb6403afb@nixpkgs.nixlore.dev>
In-Reply-To: <602745@nixpkgs.nixlore.dev>
References: <602745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602745/commits/e51eb6403afbf8574a2246dce4ee70391a552f0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream/default.nix | 2 --
 pkgs/development/ocaml-modules/dream/pure.nix    | 6 ++++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dream/default.nix b/pkgs/development/ocaml-modules/dream/default.nix
index d1e0356e3749..8da5a79bdf13 100644
--- a/pkgs/development/ocaml-modules/dream/default.nix
+++ b/pkgs/development/ocaml-modules/dream/default.nix
@@ -4,7 +4,6 @@
   lwt_ppx,
   camlp-streams,
   caqti-lwt,
-  cstruct,
   digestif,
   dream-httpaf,
   graphql-lwt,
@@ -35,7 +34,6 @@ buildDunePackage {
   propagatedBuildInputs = [
     caqti-lwt
     camlp-streams
-    cstruct
     digestif
     dream-httpaf
     dream-pure
diff --git a/pkgs/development/ocaml-modules/dream/pure.nix b/pkgs/development/ocaml-modules/dream/pure.nix
index 2a414132c481..6bd5db7b3708 100644
--- a/pkgs/development/ocaml-modules/dream/pure.nix
+++ b/pkgs/development/ocaml-modules/dream/pure.nix
@@ -12,11 +12,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dream-pure";
-  version = "1.0.0";
+  version = "2.0.0";
+
+  minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/camlworks/dream/releases/download/${finalAttrs.version}/dream-${finalAttrs.version}.tbz";
-    hash = "sha256-vrNn6aviUJfGxDxGbm7ZrDJJI9sKzczazoNl9SEPhW4=";
+    hash = "sha256-MAI179MiB6eUhnODu/lYzkFNH8qPvd+eybNBp39/psg=";
   };
 
   buildInputs = [ lwt_ppx ];
