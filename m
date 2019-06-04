From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Tue, 04 Jun 2019 13:43:52 +0000
Message-ID: <62256.c498677482@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-498677482
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR these are the packages that are broken by this update:

- ocamlPackages.camomile
- ocamlPackages.sqlexpr
- ocamlPackages.lwt_camlp4

Depends on ocamlPackages.camomile:
- liquidsoap
- ocamlPackages.zed
- ocamlPackages.ocaml_gettext
- ocamlPackages.javalib
- libguestfs
- libguestfs-with-appliance
- ocamlPackages.lambdaTerm
- ocamlPackages.sawja
- virt-top
- python37Packages.guestfs
- python27Packages.guestfs
- ocamlPackages.utop
- vagrant
- ocamlPackages.bap
- ocamlPackages.reason
- libbap
- python27Packages.bap
- python37Packages.bap

Depends on ocamlPackages.sqlexpr:
- ocamlPackages.ppx_sqlexpr

Depends on ocamlPackages.lwt_camlp4:
- ocamlPackages.eliom
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit

and the following patch is enough to have lwt_camlp4 and its dependencies build:

```diff
diff --git a/pkgs/development/ocaml-modules/lwt/camlp4.nix b/pkgs/development/ocaml-modules/lwt/camlp4.nix
index 53f0435f462..5367ef3f9f2 100644
--- a/pkgs/development/ocaml-modules/lwt/camlp4.nix
+++ b/pkgs/development/ocaml-modules/lwt/camlp4.nix
@@ -15,6 +15,8 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ camlp4 ];
 
+  preBuild = "rm META.lwt_camlp4";
+
   meta = {
     description = "Camlp4 syntax extension for Lwt (deprecated)";
     license = lib.licenses.lgpl21;
@@ -22,4 +24,3 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
   };
 }
```
