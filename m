From: "Konstantinos Lambrou-Latreille" <koslambrou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hdt: init at 1.3.3
Date: Mon, 11 May 2020 23:00:01 +0000
Message-ID: <87634.patch.d6621515ddd2@nixpkgs.nixlore.dev>
In-Reply-To: <87634@nixpkgs.nixlore.dev>
References: <87634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87634/commits/d6621515ddd2f80c6d1ccfe5e8ce42b810611606
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the hdt package in Nixpkgs.
---
 maintainers/maintainer-list.nix            |  6 +++++
 pkgs/development/libraries/hdt/default.nix | 31 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/hdt/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58ca670ad424..514b98f6c0a9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4102,6 +4102,12 @@
     githubId = 524268;
     name = "Koral";
   };
+  koslambrou = {
+    email = "koslambroulatreille@protonmail.com";
+    github = "koslambrou";
+    githubId = 2037002;
+    name = "Konstantinos";
+  };
   kovirobi = {
     email = "kovirobi@gmail.com";
     github = "kovirobi";
diff --git a/pkgs/development/libraries/hdt/default.nix b/pkgs/development/libraries/hdt/default.nix
new file mode 100644
index 000000000000..b90baa08925d
--- /dev/null
+++ b/pkgs/development/libraries/hdt/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, automake, autoconf, libtool, zlib, pkg-config, serd }:
+
+stdenv.mkDerivation rec {
+  pname = "hdt";
+  version = "1.3.3";
+
+  src = fetchGit {
+    name = "hdt-${version}";
+    url = "https://github.com/rdfhdt/hdt-cpp.git";
+    ref = "refs/tags/v${version}";
+    rev = "b90d8a3cbb9d976c4a654d25762ee5063ff32a76";
+  };
+
+  phases = "unpackPhase patchPhase preConfigurePhases configurePhase buildPhase installPhase";
+
+  buildInputs = [ automake autoconf libtool zlib pkg-config serd ];
+
+  propogatedBuildInputs = [];
+
+  patchPhase = "patchShebangs ./autogen.sh";
+
+  preConfigurePhases = "./autogen.sh";
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.rdfhdt.org/";
+    description = "Header Dictionary Triples (HDT) is a compression format for RDF data that can also be queried for Triple Patterns.";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.koslambrou ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7998b7ac437f..a43504e4ad34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12173,6 +12173,8 @@ in
 
   haxor-news = callPackage ../applications/misc/haxor-news { };
 
+  hdt = callPackage ../development/libraries/hdt {};
+
   herqq = libsForQt5.callPackage ../development/libraries/herqq { };
 
   heyefi = haskellPackages.heyefi;
