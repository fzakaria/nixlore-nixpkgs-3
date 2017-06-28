From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ndn-cxx, nfd, ndn-tools, repo-ng: Fix up quotes in configurePhase.
Date: Wed, 28 Jun 2017 07:17:10 +0000
Message-ID: <26923.patch.a2b5c0916821@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/a2b5c091682110ffbf71b157fed70895b6459755
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/named-data/nfd/default.nix                | 7 ++++---
 pkgs/tools/networking/named-data/ndn-tools/default.nix | 6 +++---
 pkgs/tools/networking/named-data/repo-ng/default.nix   | 6 +++---
 3 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
index 8386604d19d1..fb9e73aed003 100644
--- a/pkgs/servers/named-data/nfd/default.nix
+++ b/pkgs/servers/named-data/nfd/default.nix
@@ -16,9 +16,10 @@ stdenv.mkDerivation {
   preConfigure = ''
     patchShebangs waf
     ./waf configure \
-      --boost-includes=${boost.dev}/include \
-      --boost-libs=${boost.out}/lib \
-      --prefix=$out
+      --boost-includes="${boost.dev}/include" \
+      --boost-libs="${boost.out}/lib" \
+      --without-websocket \
+      --prefix="$out"
   '';
   buildPhase = ''
     ./waf
diff --git a/pkgs/tools/networking/named-data/ndn-tools/default.nix b/pkgs/tools/networking/named-data/ndn-tools/default.nix
index c93f552a7c9f..0332c407cfb3 100644
--- a/pkgs/tools/networking/named-data/ndn-tools/default.nix
+++ b/pkgs/tools/networking/named-data/ndn-tools/default.nix
@@ -16,9 +16,9 @@ in stdenv.mkDerivation {
   preConfigure = ''
     patchShebangs waf
     ./waf configure \
-      --boost-includes=${boost.dev}/include \
-      --boost-libs=${boost.out}/lib \
-      --prefix=$out
+      --boost-includes="${boost.dev}/include" \
+      --boost-libs="${boost.out}/lib" \
+      --prefix="$out"
   '';
   buildPhase = ''
     ./waf
diff --git a/pkgs/tools/networking/named-data/repo-ng/default.nix b/pkgs/tools/networking/named-data/repo-ng/default.nix
index 102c0ac92fa3..4e6dbdc1f93f 100644
--- a/pkgs/tools/networking/named-data/repo-ng/default.nix
+++ b/pkgs/tools/networking/named-data/repo-ng/default.nix
@@ -16,10 +16,10 @@ stdenv.mkDerivation {
   preConfigure = ''
     patchShebangs waf
     ./waf configure \
-      --boost-includes=${boost.dev}/include \
-      --boost-libs=${boost.out}/lib \
+      --boost-includes="${boost.dev}/include" \
+      --boost-libs="${boost.out}/lib" \
       --with-tests \
-      --prefix=$out
+      --prefix="$out"
   '';
   buildPhase = ''
     ./waf
