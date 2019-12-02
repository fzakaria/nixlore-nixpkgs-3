From: "Alexandre Esteves" <2335822+alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Apply suggestions from code review
Date: Mon, 02 Dec 2019 06:05:11 +0000
Message-ID: <74818.patch.9017bd85eef6@nixpkgs.nixlore.dev>
In-Reply-To: <74818@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818/commits/9017bd85eef63d258eac2d33253088700ea63e3b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/irmin/default.nix | 2 +-
 pkgs/top-level/ocaml-packages.nix                | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
index c7336544016c..8c23e93b96ad 100644
--- a/pkgs/development/ocaml-modules/irmin/default.nix
+++ b/pkgs/development/ocaml-modules/irmin/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
     sha256 = "0f272h9d0hs0wn5m30348wx7vz7524yk40wx5lx895vv3r3p7q7c";
   };
 
-  buildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];
+  propagatedBuildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];
 
   doCheck = true;
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ecc66094a03f..ff328ea2f4af 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -314,7 +314,7 @@ let
       then callPackage ../development/ocaml-modules/ipaddr { }
       else ipaddr_p4;
 
-    irmin = callPackage ../development/ocaml-modules/irmin { };
+    irmin_1 = callPackage ../development/ocaml-modules/irmin/1.4.nix { };
 
     iso8601 = callPackage ../development/ocaml-modules/iso8601 { };
 
