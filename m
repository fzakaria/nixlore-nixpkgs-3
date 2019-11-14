From: "jitwit" <jrn@bluefarm.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchgit -> fetchFromGitHub
Date: Thu, 14 Nov 2019 20:47:19 +0000
Message-ID: <73419.patch.f02a2e57afb6@nixpkgs.nixlore.dev>
In-Reply-To: <73419@nixpkgs.nixlore.dev>
References: <73419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73419/commits/f02a2e57afb6361f46c65f3e3041edfb1fb60bd3
X-GitHub-Login: jitwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chez-modules/chez-matchable/default.nix       | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/chez-modules/chez-matchable/default.nix b/pkgs/development/chez-modules/chez-matchable/default.nix
index af2ce75db29e..2b3de233f9b7 100644
--- a/pkgs/development/chez-modules/chez-matchable/default.nix
+++ b/pkgs/development/chez-modules/chez-matchable/default.nix
@@ -1,13 +1,14 @@
-{ stdenv, fetchgit, chez }:
+{ stdenv, fetchFromGitHub, chez }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "chez-matchable";
-  version = "1.0";
+  version = "20160306";
 
-  src = fetchgit {
-    url = "https://github.com/fedeinthemix/chez-matchable.git";
-    rev = "73e46432ae70ec72eba6ef116bd84ad9ee38b2f2";
-    sha256 = "0rvb177m3vfq625nj7dawgm323jvx3in3nq6xdw8z4psn3bn1ag9";
+  src = fetchFromGitHub {
+    owner = "fedeinthemix";
+    repo = "chez-matchable";
+    rev = "v${version}";
+    sha256 = "02qn7x348p23z1x5lwhkyj7i8z6mgwpzpnwr8dyina0yzsdkr71s";
   };
 
   buildInputs = [ chez ];
