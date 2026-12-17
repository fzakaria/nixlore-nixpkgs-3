From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.lwt:_6.1.2_=E2=86=92_6.1.4?=
Date: Thu, 17 Dec 2026 20:55:13 +0000
Message-ID: <603924.patch.760ea70eda6d@nixpkgs.nixlore.dev>
In-Reply-To: <603924@nixpkgs.nixlore.dev>
References: <603924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603924/commits/760ea70eda6dacec2d0b3b2d5733904c086c2b50
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwt/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt/default.nix b/pkgs/development/ocaml-modules/lwt/default.nix
index 065bb32e1f1f..1c272044d96c 100644
--- a/pkgs/development/ocaml-modules/lwt/default.nix
+++ b/pkgs/development/ocaml-modules/lwt/default.nix
@@ -5,9 +5,10 @@
   buildDunePackage,
   cppo,
   dune-configurator,
+  ppx_devtools-optcomp,
   ocplib-endian,
   ppxlib,
-  version ? if lib.versionAtLeast ppxlib.version "0.36" then "6.1.2" else "5.9.1",
+  version ? if lib.versionAtLeast ppxlib.version "0.36" then "6.1.4" else "5.9.1",
 }:
 
 buildDunePackage {
@@ -22,13 +23,18 @@ buildDunePackage {
       {
         "5.9.1" = "sha256-oPYLFugMTI3a+hmnwgUcoMgn5l88NP1Roq0agLhH/vI=";
         "5.9.2" = "sha256-pzowRN1wwaF2iMfMPE7RCtA2XjlaXC3xD0yznriVfu8=";
-        "6.1.2" = "sha256-9Uxo1ekB3VcvdR4FCVdVWzvPHuVwflYIdD/fWvg0/kc=";
+        "6.1.4" = "sha256-mI1K/krHZjVpYPb2n6opYONp04DaFMtj3Lx1DbrEvyk=";
       }
       ."${version}";
   };
 
   nativeBuildInputs = [ cppo ];
-  buildInputs = [ dune-configurator ];
+  buildInputs = [
+    dune-configurator
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "6.1.3") [
+    ppx_devtools-optcomp
+  ];
   propagatedBuildInputs = [
     libev
     ocplib-endian
