From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fetchfossil: Require rev.
Date: Fri, 19 Aug 2016 06:12:38 +0000
Message-ID: <17837.patch.2d94071cc4ad@nixpkgs.nixlore.dev>
In-Reply-To: <17837@nixpkgs.nixlore.dev>
References: <17837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17837/commits/2d94071cc4ad420a488833c674e9e39d8c153bf2
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise no bumps are done when upstream changes. Not sure how to ping the
repository and check without just doing the clone.
---
 pkgs/build-support/fetchfossil/builder.sh  | 4 ++--
 pkgs/build-support/fetchfossil/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchfossil/builder.sh b/pkgs/build-support/fetchfossil/builder.sh
index 89bfeb89cfc0..5f08aca424fe 100644
--- a/pkgs/build-support/fetchfossil/builder.sh
+++ b/pkgs/build-support/fetchfossil/builder.sh
@@ -1,5 +1,5 @@
 source $stdenv/setup
-header "Cloning Fossil $url into $out"
+header "Cloning Fossil $url [$rev] into $out"
 
 # Fossil, bless its adorable little heart, wants to write global configuration
 # to $HOME/.fossil. AFAICT, there is no way to disable this functionality.
@@ -13,7 +13,7 @@ mkdir fossil-clone
 WORKDIR=$(pwd)
 mkdir $out
 pushd $out
-fossil open "$WORKDIR/fossil-clone.fossil"
+fossil open "$WORKDIR/fossil-clone.fossil" "$rev"
 popd
 
 # Just nuke the checkout file.
diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index 54b9e78c5d64..e0bde91f1201 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -1,6 +1,6 @@
 {stdenv, fossil}:
 
-{name ? null, url, rev ? null, md5 ? null, sha256 ? null}:
+{name ? null, url, rev, md5 ? null, sha256 ? null}:
 
 stdenv.mkDerivation {
   name = "fossil-archive" + (if name != null then "-${name}" else "");
