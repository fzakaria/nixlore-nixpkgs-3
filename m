From: "Pierre" <github@dyn.matri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] folly: 2019.05.27.00 -> 2019.06.10.00
Date: Thu, 13 Jun 2019 18:36:07 +0000
Message-ID: <63097.patch.a23f3cc2420b@nixpkgs.nixlore.dev>
In-Reply-To: <63097@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097/commits/a23f3cc2420b064af45c798b91684a3a67a10c26
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folly/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 00ac6abbc8eb..affd0429a9c0 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -2,14 +2,14 @@
 , google-gflags, libiberty, openssl }:
 
 stdenv.mkDerivation rec {
-  name = "folly-${version}";
-  version = "2019.05.27.00";
+  pname = "folly";
+  version = "2019.06.10.00";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "folly";
     rev = "v${version}";
-    sha256 = "00xacaziqllps069xzg7iz68rj5hr8mj3rbi4shkrr9jq51y9ikj";
+    sha256 = "1lli9a01ypna6kcw00mapknjb4cdrgiggn1rsj1ayji1fwmcyyfn";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -25,8 +25,6 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     description = "An open-source C++ library developed and used at Facebook";
     homepage = https://github.com/facebook/folly;
