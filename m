From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] comby, hack_parallel: Use Dune2
Date: Thu, 02 Jan 2020 16:28:07 +0000
Message-ID: <76828.patch.b5bdc1dbaac7@nixpkgs.nixlore.dev>
In-Reply-To: <76828@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828/commits/b5bdc1dbaac75dc80568d252f31568bc5c791b06
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File "/nix/store/5j7s3mgkvx6l0cgk7wvrbzznfq4msbaw-ocaml4.10.0-core_kernel-0.14.0/lib/ocaml/4.10.0/site-lib/core_kernel/dune-package", line 1, characters 11-14:
1 | (lang dune 2.8)
               ^^^
Error: Version 2.8 of dune is not supported.
Supported versions:
- 0.0
- 1.0 to 1.11
Done: 0/0 (jobs: 0)
---
 pkgs/development/ocaml-modules/hack_parallel/default.nix | 2 ++
 pkgs/development/tools/ocaml/comby/default.nix           | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
index 907dd940b57c..7fc6c9867383 100644
--- a/pkgs/development/ocaml-modules/hack_parallel/default.nix
+++ b/pkgs/development/ocaml-modules/hack_parallel/default.nix
@@ -19,6 +19,8 @@ buildDunePackage rec {
     sha256 = "051hbnj4lvvfdb3vs14apl7kwpdn9rbalnllfdc4xnhv3rzzxsyk";
   };
 
+  useDune2 = true;
+
   buildInputs = [ core ppx_deriving ppxlib sexplib ];
 
   patches = [ ./dune-static-libs.diff ];
diff --git a/pkgs/development/tools/ocaml/comby/default.nix b/pkgs/development/tools/ocaml/comby/default.nix
index bf794f6766f0..7c999f6ca37c 100644
--- a/pkgs/development/tools/ocaml/comby/default.nix
+++ b/pkgs/development/tools/ocaml/comby/default.nix
@@ -31,6 +31,8 @@ buildDunePackage rec {
     sha256 = "15pyfal1y4djhq616s05f03ifwsh6l9l0wmh34jhhyks7zafvq3r";
   };
 
+  useDune2 = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     pcre
