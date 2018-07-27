From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] make-derivation: install all outputs
Date: Fri, 27 Jul 2018 23:36:58 +0000
Message-ID: <44168.patch.ddf58a1e77db@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168/commits/ddf58a1e77dbfba570d06cb0006a1c9385a1698d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This confuses users too much and to me seems to have very little
benefit. Since it only effect “declarative” installation, it doesn’t
seem helpful to not give every output available. In this case, users
want what would normally be included in the /zlib/ package, not just
one output.

Fixes #44144
Fixes #24717
---
 pkgs/stdenv/generic/make-derivation.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6afd4e3a05eb..8d3269b20b3f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -253,17 +253,14 @@ rec {
           # lets have a clean always accessible version here.
           inherit name;
 
-          # If the packager hasn't specified `outputsToInstall`, choose a default,
-          # which is the name of `p.bin or p.out or p`;
-          # if he has specified it, it will be overridden below in `// meta`.
-          #   Note: This default probably shouldn't be globally configurable.
-          #   Services and users should specify outputs explicitly,
-          #   unless they are comfortable with this default.
-          outputsToInstall =
-            let
-              outs = outputs'; # the value passed to derivation primitive
-              hasOutput = out: builtins.elem out outs;
-            in [( lib.findFirst hasOutput null (["bin" "out"] ++ outs) )];
+          # By default, just install all outputs. This would
+          # previously only install one output, but this led to much
+          # confusion from users expecting all of the outputs to be
+          # available. If you do not wants to make every output
+          # available, individual packages can still specify a
+          # default. Notice that this will only affect “nix-env -i”
+          # and not normal Nixpkgs dependency behavior.
+          outputsToInstall = outputs';
         }
         // attrs.meta or {}
         # Fill `meta.position` to identify the source location of the package.
