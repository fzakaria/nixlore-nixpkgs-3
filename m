From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] swh_lvs: git 2013-05-17 -> 1.0.16
Date: Tue, 01 Nov 2016 02:00:40 +0000
Message-ID: <20045.patch.a1e0dea39646@nixpkgs.nixlore.dev>
In-Reply-To: <20045@nixpkgs.nixlore.dev>
References: <20045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20045/commits/a1e0dea39646d6ee110ffe198ac1e780e3df8b62
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/swh-lv2/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/swh-lv2/default.nix b/pkgs/applications/audio/swh-lv2/default.nix
index ab1ba242cfd4..faa895e2e309 100644
--- a/pkgs/applications/audio/swh-lv2/default.nix
+++ b/pkgs/applications/audio/swh-lv2/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchgit, fftwSinglePrec, libxslt, lv2, pkgconfig }:
+{ stdenv, fetchurl, fftwSinglePrec, libxslt, lv2, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  name = "swh-lv2-git-2013-05-17";
+  name = "swh-lv2-v${version}";
+  version = "1.0.16";
 
-  src = fetchgit {
-    url = "https://github.com/swh/lv2.git";
-    rev = "978d5d8f549fd22048157a6d044af0faeaacbd7f";
-    sha256 = "10jj8sp67caxvmzjxwyzapc34jpry5nrkkp49kyyvyk5dgkpbsjw";
+  src = fetchurl {
+    url = "https://github.com/swh/lv2/archive/v${version}.tar.gz";
+    sha256 = "0j1mih0lp4fds07knp5i32in515sh0df1qi6694pmyz2wqnm295w";
   };
 
   patchPhase = ''
