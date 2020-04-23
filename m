From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] pare back comments
Date: Thu, 23 Apr 2020 00:09:08 +0000
Message-ID: <85827.patch.240bf06d3334@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/240bf06d3334c0f4b4a2c0d85fe437e199c032f7
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/deps.nix | 29 +------------------------
 1 file changed, 1 insertion(+), 28 deletions(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index c0e3e7c5529e..51757c0e0d99 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -70,13 +70,6 @@ rec {
       sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
 
       /*
-      This feels a little dumb; I assume it's wrongish. I was hoping
-      to be able to filter the source down to knock out parts of the
-      source that I'm not using, but I get errors just trying to get
-      *anything* working with the approaches commented out below.
-
-      On IRC eadwu[m] suggested dropping them in extraPostFetch.
-
       It's not critical to drop most of these; the primary target is
       the vendored fork of Python-2.7.13, which is ~ 55M and over 3200
       files, dozens of which get interpreter script patches in fixup.
@@ -85,31 +78,13 @@ rec {
         #find . -maxdepth 1 -type d | sort
         rm -rf Python-2.7.13 benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
         # find . -maxdepth 1 -type d | sort
-      ''; # breakers: doc, pgen2, vendor
+      '';
     };
 
-    # src = stdenv.lib.cleanSourceWith {
-    #   src = fetchFromGitHub {
-    #     owner = "oilshell";
-    #     repo = "oil";
-    #     rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
-    #     sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
-    #   };
-    #   filter = stdenv.lib.cleanSourceFilter;
-    # };
-
-    # src = stdenv.lib.sourceByRegex (fetchFromGitHub {
-    #   owner = "oilshell";
-    #   repo = "oil";
-    #   rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
-    #   sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
-    # }) [".*"];
-
     # TODO: not sure why I'm having to set this for nix-build...
     #       can anyone tell if I'm doing something wrong?
     SOURCE_DATE_EPOCH = 315532800;
 
-
     # These aren't, strictly speaking, nix/nixpkgs specific, but I've
     # had hell upstreaming them. Pulling from resholve source and
     # passing in from resholve.nix
@@ -119,7 +94,6 @@ rec {
 
     nativeBuildInputs = [ re2c file ];
 
-    # runtime deps
     propagatedBuildInputs = with pythonPackages; [ six typing ];
 
     doCheck = true;
@@ -129,7 +103,6 @@ rec {
       build/dev.sh all
     '';
 
-    # Patch shebangs so Nix can find all executables
     postPatch = ''
       patchShebangs asdl build core doctools frontend native oil_lang
     '';
