From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_30/74]_ocamlPackages.posix:_4.0.2_=E2=86=92_4.1.0?=
Date: Thu, 31 Dec 2026 04:00:28 +0000
Message-ID: <609704.patch.db3487a429dd@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/db3487a429dd83a0bdd49d2626a2bfa659092610
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/posix/base.nix   | 4 ++--
 pkgs/development/ocaml-modules/posix/socket.nix | 3 ---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/posix/base.nix b/pkgs/development/ocaml-modules/posix/base.nix
index 2b36a96f08f8..1198f4f4609a 100644
--- a/pkgs/development/ocaml-modules/posix/base.nix
+++ b/pkgs/development/ocaml-modules/posix/base.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "posix-base";
-  version = "4.0.2";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-posix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nBSIuz4WEnESlECdKujEcSxFOcSBFxW1zo7J/lT/lCY=";
+    hash = "sha256-07j7qTTxhWQQ7UxNmvG4ugtu+U3UQChAE/yM1sGqyAw=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/posix/socket.nix b/pkgs/development/ocaml-modules/posix/socket.nix
index f7b5fb473b02..d5487c39b63e 100644
--- a/pkgs/development/ocaml-modules/posix/socket.nix
+++ b/pkgs/development/ocaml-modules/posix/socket.nix
@@ -1,7 +1,6 @@
 {
   buildDunePackage,
   posix-base,
-  dune-configurator,
 }:
 
 buildDunePackage {
@@ -11,8 +10,6 @@ buildDunePackage {
 
   minimalOCamlVersion = "4.12";
 
-  buildInputs = [ dune-configurator ];
-
   propagatedBuildInputs = [ posix-base ];
 
   doCheck = true;
