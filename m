From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchzip: respect the `name` argument
Date: Mon, 13 Jul 2015 12:38:49 +0000
Message-ID: <8795.patch.d888a7b12fa4@nixpkgs.nixlore.dev>
In-Reply-To: <8795@nixpkgs.nixlore.dev>
References: <8795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8795/commits/d888a7b12fa4b0a93a99b6b632dc006b0bc6d55a
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this `fetchzip` breaks if `url` doesn’t end with `zip`,
even if proper `name` was given.

The proper fix is to replace `baseNameOf url` with `baseNameOf name`,
but this doesn’t work currently due to NixOS/nix#574.
---
 pkgs/build-support/fetchzip/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 46e7d917160c..993b47ddf44e 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -12,14 +12,15 @@
 , url
 , ... } @ args:
 
-lib.overrideDerivation (fetchurl ({
+lib.overrideDerivation (fetchurl (rec {
   name = args.name or (baseNameOf url);
 
   recursiveHash = true;
 
   downloadToTemp = true;
 
-  postFetch =
+
+  postFetch = let baseName = baseNameOf ("/" + name); in
     ''
       export PATH=${unzip}/bin:$PATH
       mkdir $out
@@ -28,7 +29,9 @@ lib.overrideDerivation (fetchurl ({
       mkdir "$unpackDir"
       cd "$unpackDir"
 
-      renamed="$TMPDIR/${baseNameOf url}"
+      # FIXME: Uncomment and drop `let baseName =` when NixOS/nix#582 is merged
+      #renamed="$TMPDIR/[dollar]{baseNameOf name}"
+      renamed="$TMPDIR/${baseName}"
       mv "$downloadedFile" "$renamed"
       unpackFile "$renamed"
 
