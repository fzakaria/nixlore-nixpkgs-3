From: "Ryan Artecona" <ryanartecona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unison: fix on darwin
Date: Mon, 21 Jan 2019 23:08:52 +0000
Message-ID: <54448.patch.f4d5a5afb9d0@nixpkgs.nixlore.dev>
In-Reply-To: <54448@nixpkgs.nixlore.dev>
References: <54448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54448/commits/f4d5a5afb9d0253e6b4b637842f7a0da6ba0f8b3
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unison is currently broken by default under Darwin due to a build
failure in libglade, which is a transient dependency for unison's gtk2
GUI.

Unison technically has a native macOS UI, so it should in principle be
possible to package it here and enable it instead of the gtk2 UI by
default in darwin, but I struggled to get there. Short of that, a
working unison install with a CLI but no GUI is preferable to no unison
at all on darwin.

The 'UISTYLE=text' option tells the unison makefile to build without any
GUI support. This makes the package flag 'enableX11 = false' effectively
disable any other unison GUI too, as a simple way of supporting the
darwin case above.
---
 pkgs/applications/networking/sync/unison/default.nix | 2 +-
 pkgs/top-level/ocaml-packages.nix                    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index ed48bce7b2e2..48fc615f3c4b 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (rec {
   echo -e '\ninstall:\n\tcp $(FSMONITOR)$(EXEC_EXT) $(INSTALLDIR)' >> fsmonitor/linux/Makefile
   '';
 
-  makeFlags = "INSTALLDIR=$(out)/bin/" + (if enableX11 then " UISTYLE=gtk2" else "")
+  makeFlags = "INSTALLDIR=$(out)/bin/" + (if enableX11 then " UISTYLE=gtk2" else " UISTYLE=text")
     + (if ! ocaml.nativeCompilers then " NATIVE=false" else "");
 
   preInstall = "mkdir -p $out/bin";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8df57e8d710a..2fb605c568d7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1054,7 +1054,7 @@ let
     };
 
     unison = callPackage ../applications/networking/sync/unison {
-      enableX11 = config.unison.enableX11 or true;
+      enableX11 = config.unison.enableX11 or pkgs.stdenv.targetPlatform.isLinux;
     };
 
     hol_light = callPackage ../applications/science/logic/hol_light {
