From: "Benjamin Hougland" <benjamin.hougland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] babashka: added myself to maintainers-list
Date: Mon, 30 Mar 2020 13:33:27 +0000
Message-ID: <83776.patch.306a07b77bdc@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776/commits/306a07b77bdc9ed4fa3906a4f1f70b0735f1a24a
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/tools/misc/babashka/default.nix | 2 +-
 pkgs/top-level/all-packages.nix      | 2 +-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b59199bc767c..bc120ec34d8a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -964,6 +964,12 @@
     githubId = 2071583;
     name = "Benjamin Hipple";
   };
+  bhougland = {
+    email = "benjamin.hougland@gmail.com";
+    github = "bhougland18";
+    githubId = 28444296;
+    name = "Benjamin Hougland";
+  };
   binarin = {
     email = "binarin@binarin.ru";
     github = "binarin";
diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
index 207d383162a0..88dd9df28431 100644
--- a/pkgs/tools/misc/babashka/default.nix
+++ b/pkgs/tools/misc/babashka/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec{
 
   reflectionJson = fetchurl {
     name = "reflection.json";
-    url = "https://github.com/borkdude/${pname}/v${version}/${pname}-${version}-reflection.json";
+    url = "https://github.com/borkdude/${pname}/releases/download/v${version}/${pname}-${version}-reflection.json";
     sha256 = "1m1nwdxjsc6bkdzkbsll316ly0c3qxaimjzyfph1220irjxnm7xf";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1665a79b6e29..3023cfcc03cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -143,7 +143,7 @@ in
     deps = [ innoextract file-rename ]; }
     ../build-support/setup-hooks/gog-unpack.sh;
 
-  babashka = allPackage ../tools/misc/babashka { };
+  babashka = callPackage ../tools/misc/babashka { };
 
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
