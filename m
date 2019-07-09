From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olm: 3.0.0 -> 3.1.3, gitlab
Date: Tue, 09 Jul 2019 12:06:18 +0000
Message-ID: <64509.patch.50cd1567f969@nixpkgs.nixlore.dev>
In-Reply-To: <64509@nixpkgs.nixlore.dev>
References: <64509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64509/commits/50cd1567f9693a3cd188c66b3eb49d92bf960ed0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/olm/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
index 49daff30e7b5..7873ea83f473 100644
--- a/pkgs/development/libraries/olm/default.nix
+++ b/pkgs/development/libraries/olm/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchFromGitLab }:
 
 stdenv.mkDerivation rec {
-  name = "olm-${version}";
-  version = "3.0.0";
+  pname = "olm";
+  version = "3.1.3";
 
   meta = {
     description = "Implements double cryptographic ratchet and Megolm ratchet";
@@ -11,9 +11,12 @@ stdenv.mkDerivation rec {
     platforms = with stdenv.lib.platforms; darwin ++ linux;
   };
 
-  src = fetchurl {
-    url = "https://matrix.org/git/olm/snapshot/${name}.tar.gz";
-    sha256 = "1iivxjk458v9lhqgzp0c4k5azligsh9k3rk6irf9ssj29wzgjm2c";
+  src = fetchFromGitLab {
+    domain = "gitlab.matrix.org";
+    owner = "matrix-org";
+    repo = "olm";
+    rev = "ebd3ba6cc17862aefc9cb3299d60aeae953cc143"; # can't seem to specify the tag?
+    sha256 = "19lpdhl6qvc8arahy4z0989q92paq68bd8a44x2ynwvppzhv37k2";
   };
 
   doCheck = true;
