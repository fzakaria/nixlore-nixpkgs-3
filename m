From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromGitHub: make owner and repo accessible
Date: Fri, 29 Jun 2018 14:04:19 +0000
Message-ID: <42771.patch.16fafe885092@nixpkgs.nixlore.dev>
In-Reply-To: <42771@nixpkgs.nixlore.dev>
References: <42771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771/commits/16fafe885092b5b24e38e65545aad19ebf70cca6
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 3 +++
 pkgs/build-support/fetchzip/default.nix | 3 +++
 pkgs/top-level/all-packages.nix         | 6 +++---
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 9fccc27ef632..aa2516d383f6 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -19,6 +19,7 @@ in
 , # Shell code executed after the file has been fetched
   # successfully. This can do things like check or transform the file.
   postFetch ? ""
+, passthru ? {}
 }:
 
 /* NOTE:
@@ -67,4 +68,6 @@ stdenvNoCC.mkDerivation {
   ];
 
   preferLocalBuild = true;
+
+  inherit passthru;
 }
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4a5381d71f20..81db30ee124e 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -12,6 +12,7 @@
 , url
 , extraPostFetch ? ""
 , name ? "source"
+, passthru ? {}
 , ... } @ args:
 
 lib.overrideDerivation (fetchurl ({
@@ -48,6 +49,8 @@ lib.overrideDerivation (fetchurl ({
       mv "$unpackDir" "$out"
     '') #*/
     + extraPostFetch;
+
+    inherit passthru;
 } // removeAttrs args [ "stripRoot" "extraPostFetch" ]))
 # Hackety-hack: we actually need unzip hooks, too
 (x: {nativeBuildInputs = x.nativeBuildInputs++ [unzip];})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5dd69afc5236..89bf9a2ce1d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -235,7 +235,7 @@ with pkgs;
   }@args: assert private -> !fetchSubmodules;
   let
     baseUrl = "https://${githubBase}/${owner}/${repo}";
-    passthruAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" "private" "githubBase" "varPrefix" ];
+    fetcherAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" "private" "githubBase" "varPrefix" ];
     varBase = "NIX${if varPrefix == null then "" else "_${varPrefix}"}_GITHUB_PRIVATE_";
     # We prefer fetchzip in cases we don't need submodules as the hash
     # is more stable in that case.
@@ -257,8 +257,8 @@ with pkgs;
     fetcherArgs = (if fetchSubmodules
         then { inherit rev fetchSubmodules; url = "${baseUrl}.git"; }
         else ({ url = "${baseUrl}/archive/${rev}.tar.gz"; } // privateAttrs)
-      ) // passthruAttrs // { inherit name; };
-  in fetcher fetcherArgs // { meta.homepage = baseUrl; inherit rev; };
+      ) // fetcherAttrs // { inherit name; passthru = { inherit owner repo rev; }; };
+  in fetcher fetcherArgs // { meta.homepage = baseUrl; };
 
   fetchFromBitbucket = {
     owner, repo, rev, name ? "source",
