From: "Brayden Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchFrom*: standardize postFetch
Date: Sat, 16 Mar 2019 03:53:19 +0000
Message-ID: <57739.patch.aed052818925@nixpkgs.nixlore.dev>
In-Reply-To: <57739@nixpkgs.nixlore.dev>
References: <57739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57739/commits/aed052818925d0a34befcf86355b07eb0b3d9d99
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postFetch argument now works as expected regardless of the fetching
method used for the major forges. If specialization is needed for
directly overriding the fetcher arguments, that is also available with
gitPostFetch, zipPostFetch, and zipExtraPostFetch.

This should make fetchFromGitHub's postFetch in particular less
surprising.
---
 .../version-management/gitea/default.nix      |  2 +-
 pkgs/build-support/fetchbitbucket/default.nix |  9 ++++--
 pkgs/build-support/fetchgithub/default.nix    | 29 ++++++++++++++-----
 pkgs/build-support/fetchgitlab/default.nix    | 21 ++++++++++----
 pkgs/build-support/fetchsavannah/default.nix  |  7 ++++-
 pkgs/games/openra/default.nix                 |  2 +-
 pkgs/games/openra/engines.nix                 |  4 +--
 pkgs/games/openra/mods.nix                    | 28 +++++++++---------
 pkgs/games/openra/packages.nix                |  2 +-
 pkgs/tools/misc/jdupes/default.nix            |  2 +-
 10 files changed, 69 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index 38aa63c1ab07..f4e9c571b663 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -17,7 +17,7 @@ buildGoPackage rec {
     sha256 = "063rfb0jwxfq91cw7gp0achqsgi3dpj1pqfi7k5md67bhp2i2si3";
     # Required to generate the same checksum on MacOS due to unicode encoding differences
     # More information: https://github.com/NixOS/nixpkgs/pull/48128
-    extraPostFetch = ''
+    postFetch = ''
       rm -rf $out/integrations
       rm -rf $out/vendor/github.com/Unknown/cae/tz/testdata
       rm -rf $out/vendor/github.com/Unknown/cae/zip/testdata
diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index a99f72e9eaa7..bb0b8cd233d6 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -1,10 +1,15 @@
 { fetchzip }:
 
 { owner, repo, rev, name ? "source"
+, postFetch ? "", zipPostFetch ? null, zipExtraPostFetch ? ""
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
   url = "https://bitbucket.org/${owner}/${repo}/get/${rev}.tar.gz";
+  ${if zipPostFetch != null then "postFetch" else null} = zipPostFetch;
+  extraPostFetch = postFetch + "\n" + zipExtraPostFetch + "\n" +
+    ''rm -f "$out"/.hg_archival.txt''; # impure file; see #12002
+} // removeAttrs args [ "owner" "repo" "rev" ]) // {
   meta.homepage = "https://bitbucket.org/${owner}/${repo}/";
-  extraPostFetch = ''rm -f "$out"/.hg_archival.txt''; # impure file; see #12002
-} // removeAttrs args [ "owner" "repo" "rev" ]) // { inherit rev; }
+  inherit rev;
+}
diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 66671dd0a6ae..2d63888ab0a8 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -3,15 +3,14 @@
 { owner, repo, rev, name ? "source"
 , fetchSubmodules ? false, private ? false
 , githubBase ? "github.com", varPrefix ? null
+, postFetch ? "", gitPostFetch ? "", zipPostFetch ? null, zipExtraPostFetch ? ""
 , ... # For hash agility
 }@args: assert private -> !fetchSubmodules;
 let
   baseUrl = "https://${githubBase}/${owner}/${repo}";
-  passthruAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" "private" "githubBase" "varPrefix" ];
+  passthruAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" "private" "githubBase" "varPrefix"
+    "postFetch" "extraPostFetch" "gitPostFetch" "zipPostFetch" "zipExtraPostFetch" ];
   varBase = "NIX${if varPrefix == null then "" else "_${varPrefix}"}_GITHUB_PRIVATE_";
-  # We prefer fetchzip in cases we don't need submodules as the hash
-  # is more stable in that case.
-  fetcher = if fetchSubmodules then fetchgit else fetchzip;
   privateAttrs = lib.optionalAttrs private {
     netrcPhase = ''
       if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
@@ -26,8 +25,22 @@ let
     '';
     netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
   };
-  fetcherArgs = (if fetchSubmodules
-    then { inherit rev fetchSubmodules; url = "${baseUrl}.git"; }
-    else ({ url = "${baseUrl}/archive/${rev}.tar.gz"; } // privateAttrs)
-  ) // passthruAttrs // { inherit name; };
+  # We prefer fetchzip in cases we don't need submodules as the hash
+  # is more stable in that case.
+  inherit (if fetchSubmodules then {
+    fetcher = fetchgit;
+    fetcherAttrs = {
+      inherit rev fetchSubmodules;
+      url = "${baseUrl}.git";
+      postFetch = postFetch + "\n" + gitPostFetch;
+    };
+  } else {
+    fetcher = fetchzip;
+    fetcherAttrs = {
+      url = "${baseUrl}/archive/${rev}.tar.gz";
+      ${if zipPostFetch != null then "postFetch" else null} = zipPostFetch;
+      extraPostFetch = postFetch + "\n" + zipExtraPostFetch;
+    } // privateAttrs;
+  }) fetcher fetcherAttrs;
+  fetcherArgs = fetcherAttrs // passthruAttrs // { inherit name; };
 in fetcher fetcherArgs // { meta.homepage = baseUrl; inherit rev; }
diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index be110cf8393e..020aa24afe36 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -1,10 +1,19 @@
 { fetchzip, lib }:
 
-# gitlab example
 { owner, repo, rev, domain ? "gitlab.com", name ? "source", group ? null
+, postFetch ? "", zipPostFetch ? null, zipExtraPostFetch ? ""
 , ... # For hash agility
-}@args: fetchzip ({
-  inherit name;
-  url = "https://${domain}/api/v4/projects/${lib.optionalString (group != null) "${lib.replaceStrings ["."] ["%2E"] group}%2F"}${lib.replaceStrings ["."] ["%2E"] owner}%2F${lib.replaceStrings ["."] ["%2E"] repo}/repository/archive.tar.gz?sha=${rev}";
-  meta.homepage = "https://${domain}/${lib.optionalString (group != null) "${group}/"}${owner}/${repo}/";
-} // removeAttrs args [ "domain" "owner" "group" "repo" "rev" ]) // { inherit rev; }
+}@args: let
+  passthruAttrs = removeAttrs args [ "domain" "owner" "group" "repo" "rev" "postFetch" "zipPostFetch" "zipExtraPostFetch" ];
+  repoPath = lib.optionalString (group != null) "${group}/" + "${owner}/${repo}";
+  urlSanitize = lib.replaceStrings ["." "/"] ["%2E" "%2F"];
+  fetcherArgs = {
+    inherit name;
+    url = "https://${domain}/api/v4/projects/${urlSanitize repoPath}/repository/archive.tar.gz?sha=${rev}";
+    ${if zipPostFetch != null then "postFetch" else null} = zipPostFetch;
+    extraPostFetch = postFetch + "\n" + zipExtraPostFetch;
+  } // passthruAttrs;
+in fetchzip fetcherArgs // {
+  meta.homepage = "https://${domain}/${repoPath}/";
+  inherit rev;
+}
diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index 994922a58679..2a4b1a716684 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -2,9 +2,14 @@
 
 # cgit example, snapshot support is optional in cgit
 { repo, rev, name ? "source"
+, postFetch ? "", zipPostFetch ? null, zipExtraPostFetch ? ""
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
   url = "https://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo}-${rev}.tar.gz";
+  ${if zipPostFetch != null then "postFetch" else null} = zipPostFetch;
+  extraPostFetch = postFetch + "\n" + zipExtraPostFetch;
+} // removeAttrs args [ "repo" "rev" ]) // {
   meta.homepage = "https://git.savannah.gnu.org/cgit/${repo}.git/";
-} // removeAttrs args [ "repo" "rev" ]) // { inherit rev; }
+  inherit rev;
+}
diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index bf243e610bde..c8c8cfae9621 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -44,7 +44,7 @@ let
   buildOpenRASet = f: args: pkgs.recurseIntoAttrs (mapAttrs callWithName (f ({
     inherit (pkgs) fetchFromGitHub;
     abbrevCommit = commit: substring 0 7 commit;
-    extraPostFetch = ''
+    postFetch = ''
       sed -i 's/curl/curl --insecure/g' $out/thirdparty/{fetch-thirdparty-deps,noget}.sh
       $out/thirdparty/fetch-thirdparty-deps.sh
     '';
diff --git a/pkgs/games/openra/engines.nix b/pkgs/games/openra/engines.nix
index 7454d32c1139..983fbb2e2f20 100644
--- a/pkgs/games/openra/engines.nix
+++ b/pkgs/games/openra/engines.nix
@@ -1,4 +1,4 @@
-{ buildOpenRAEngine, fetchFromGitHub, abbrevCommit, extraPostFetch }:
+{ buildOpenRAEngine, fetchFromGitHub, abbrevCommit, postFetch }:
 
 let
   buildUpstreamOpenRAEngine = { version, rev, sha256 }: name: (buildOpenRAEngine {
@@ -9,7 +9,7 @@ let
     src = fetchFromGitHub {
       owner = "OpenRA";
       repo = "OpenRA" ;
-      inherit rev sha256 extraPostFetch;
+      inherit rev sha256 postFetch;
     };
   } name).overrideAttrs (origAttrs: {
     postInstall = ''
diff --git a/pkgs/games/openra/mods.nix b/pkgs/games/openra/mods.nix
index ddc34dbda8f6..c46397dcd970 100644
--- a/pkgs/games/openra/mods.nix
+++ b/pkgs/games/openra/mods.nix
@@ -1,4 +1,4 @@
-{ buildOpenRAMod, fetchFromGitHub, abbrevCommit, extraPostFetch }:
+{ buildOpenRAMod, fetchFromGitHub, abbrevCommit, postFetch }:
 
 let
   unsafeBuildOpenRAMod = attrs: name: (buildOpenRAMod attrs name).overrideAttrs (_: {
@@ -25,7 +25,7 @@ in {
         rev = "b8a7dd52ff893ed8225726d4ed4e14ecad748404";
         sha256 = "0dyk861qagibx8ldshz7d2nrki9q550f6f0wy8pvayvf1gv1dbxj";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -50,7 +50,7 @@ in {
         rev = version;
         sha256 = "0p0izykjnz7pz02g2khp7msqa00jhjsrzk9y0g29dirmdv75qa4r";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
     assetsError = ''
@@ -78,7 +78,7 @@ in {
         rev = "e08b75c2add30439228ea3dd61d6be60d1800329";
         sha256 = "125vf962p69ajrh5pxgfwsi0ksczqwvlw5kn2fvffiwvh8d5in23";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -102,7 +102,7 @@ in {
         rev = version;
         sha256 = "1x6byz37s8qcpqj902zvkvbv95rv2mv2kj35c12gbpyc92xkqkq0";
         name = "generals-alpha-engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -126,7 +126,7 @@ in {
         rev = "4e8eab4ca00d1910203c8a103dfd2c002714daa8";
         sha256 = "1yyqparf93x8yzy1f46gsymgkj5jls25v2yc7ighr3f7mi3igdvq";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   } name).overrideAttrs (origAttrs: {
@@ -155,7 +155,7 @@ in {
         rev = "52109c0910f479753704c46fb19e8afaab353c83";
         sha256 = "0ga3855j6bc7h81q03cw6laiaiz12915zg8aqah1idvxbzicfy7l";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -179,7 +179,7 @@ in {
         rev = version;
         sha256 = "1pgi3zaq9fwwdq6yh19bwxscslqgabjxkvl9bcn1a5agy4bfbqk5";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
     assetsError = ''
@@ -207,7 +207,7 @@ in {
         rev = version;
         sha256 = "0ps9x379plrrj1hnj4fpr26lc46mzgxknv5imxi0bmrh5y4781ql";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -232,7 +232,7 @@ in {
         rev = "f3873ae242803051285994d77eb26f4b951594b5";
         sha256 = "02rv29wja0p5d083pd087daz7x7pp5b9ym7sci2fhg3mrnaqgwkp";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
     assetsError = ''
@@ -261,7 +261,7 @@ in {
         rev = "d3545c0b751aea2105748eddaab5919313e35314";
         sha256 = "1jsldl6vnf3r9dzppdm4z7kqbrzkidda5k74wc809i8c4jjnq9rq";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -285,7 +285,7 @@ in {
         rev = "6de92de8d982094a766eab97a92225c240d85493";
         sha256 = "0ps9x379plrrj1hnj4fpr26lc46mzgxknv5imxi0bmrh5y4781ql";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -309,7 +309,7 @@ in {
         rev = version;
         sha256 = "1p5hgxxvxlz8480vj0qkmnxjh7zj3hahk312m0zljxfdb40652w1";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
   };
@@ -333,7 +333,7 @@ in {
         rev = version;
         sha256 = "1pgi3zaq9fwwdq6yh19bwxscslqgabjxkvl9bcn1a5agy4bfbqk5";
         name = "engine";
-        inherit extraPostFetch;
+        inherit postFetch;
       };
     };
     assetsError = ''
diff --git a/pkgs/games/openra/packages.nix b/pkgs/games/openra/packages.nix
index c09b697771a3..61a5a2ba4320 100644
--- a/pkgs/games/openra/packages.nix
+++ b/pkgs/games/openra/packages.nix
@@ -32,7 +32,7 @@ let
   */
   buildOpenRASet = f: args: builtins.mapAttrs (name: value: if builtins.isFunction value then value name else value) (f ({
     inherit (pkgs) fetchFromGitHub;
-    extraPostFetch = ''
+    postFetch = ''
       sed -i 's/curl/curl --insecure/g' $out/thirdparty/{fetch-thirdparty-deps,noget}.sh
       $out/thirdparty/fetch-thirdparty-deps.sh
     '';
diff --git a/pkgs/tools/misc/jdupes/default.nix b/pkgs/tools/misc/jdupes/default.nix
index 9ce06c9cf438..693c61675b34 100644
--- a/pkgs/tools/misc/jdupes/default.nix
+++ b/pkgs/tools/misc/jdupes/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     # Unicode file names lead to different checksums on HFS+ vs. other
     # filesystems because of unicode normalisation. The testdir
     # directories have such files and will be removed.
-    extraPostFetch = "rm -r $out/testdir";
+    postFetch = "rm -r $out/testdir";
   };
 
   makeFlags = [ "PREFIX=$(out)" ] ++ stdenv.lib.optional stdenv.isLinux "ENABLE_BTRFS=1";
