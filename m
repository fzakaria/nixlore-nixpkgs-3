From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] melpa-stable-packages: use fetchFromGitLab
Date: Tue, 15 Dec 2015 18:42:01 +0000
Message-ID: <11750.patch.fbc345fd69a5@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/fbc345fd69a512388bdf5428f2706891cf41ed46
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs-modes/melpa-stable-packages.json    | 21 +++++++++++--------
 .../emacs-modes/melpa-stable-packages.nix     |  5 +++--
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json
index 50e11182e44b..bc8c2fd0b0d1 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json
@@ -6195,9 +6195,10 @@
     },
     "org-if": {
         "fetch": {
-            "tag": "fetchgit",
-            "url": "https://gitlab.com/elzair/org-if.git",
-            "sha256": "dccac99a2e668144209efa19c764640473d9614777bad32b747a245249d53ab7",
+            "tag": "fetchFromGitLab",
+            "owner": "elzair",
+            "repo": "org-if",
+            "sha256": "1iyqv34b7q2k73srshcnpvfzcadq47w4rzkqp6m1d3ajk8x2vypq",
             "rev": "fab602cc1bbee7a4e99c0083e129219d3f9ed2e8"
         },
         "recipe": {
@@ -11066,9 +11067,10 @@
     },
     "punctuality-logger": {
         "fetch": {
-            "tag": "fetchgit",
-            "url": "https://gitlab.com/elzair/punctuality-logger.git",
-            "sha256": "fea22e9fc260da054ab2c081a709ad6b6d63b06391e935bc5f3c671ccf8888ec",
+            "tag": "fetchFromGitLab",
+            "owner": "elzair",
+            "repo": "punctuality-logger",
+            "sha256": "1v48i37iqrrwbyy3bscicfq66vbbml4sg0f0n950bnk0qagjx8py",
             "rev": "708cae8e67dbae293c7c4be0ca5e49d76fac6714"
         },
         "recipe": {
@@ -16040,9 +16042,10 @@
     },
     "sexp-move": {
         "fetch": {
-            "tag": "fetchgit",
-            "url": "https://gitlab.com/elzair/sexp-move.git",
-            "sha256": "7564a95c172eae85ce9b69ad3bd11c136f3daf4a4cc88f1f6107605e9ff80586",
+            "tag": "fetchFromGitLab",
+            "owner": "elzair",
+            "repo": "sexp-move",
+            "sha256": "11h5z2gmwq07c4gqzj2c9apksvqk3k8kpbb9kg78bbif2xfajr3m",
             "rev": "117f7a91ab7c25e438413753e916570122011ce7"
         },
         "recipe": {
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 8a8b7d4eb19d..ce5bfe6f7d63 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -25,13 +25,14 @@ let
 
   mkPackage = self: name: recipe:
     let drv =
-          { melpaBuild, stdenv, fetchurl, fetchcvs, fetchFromGitHub, fetchgit, fetchhg }:
+          { melpaBuild, stdenv, fetchurl, fetchcvs, fetchFromGitHub, fetchFromGitLab
+          , fetchgit, fetchhg }:
           let
             unknownFetcher =
               abort "emacs-${name}: unknown fetcher '${recipe.fetch.tag}'";
             fetch =
               {
-                inherit fetchurl fetchcvs fetchFromGitHub fetchgit fetchhg;
+                inherit fetchurl fetchcvs fetchFromGitHub fetchFromGitLab fetchgit fetchhg;
               }."${recipe.fetch.tag}"
               or unknownFetcher;
             args = builtins.removeAttrs recipe.fetch [ "tag" ];
