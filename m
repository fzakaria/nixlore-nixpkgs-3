From: "Periklis Tsirakidis" <periklis.tsirakidis@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtest: Add pkgconfig support
Date: Sat, 27 Oct 2018 20:46:36 +0000
Message-ID: <49310.patch.7fc03ce606a9@nixpkgs.nixlore.dev>
In-Reply-To: <49310@nixpkgs.nixlore.dev>
References: <49310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49310/commits/7fc03ce606a99304c272691d3bec99df57ba0c95
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtest/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtest/default.nix b/pkgs/development/libraries/gtest/default.nix
index 769cc1c768c9..ebaae85c74f1 100644
--- a/pkgs/development/libraries/gtest/default.nix
+++ b/pkgs/development/libraries/gtest/default.nix
@@ -19,8 +19,9 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/lib
+    mkdir -p $out/lib/pkgconfig
     cp -v googlemock/gtest/libgtest.a googlemock/gtest/libgtest_main.a googlemock/libgmock.a googlemock/libgmock_main.a $out/lib
+    cp -v googlemock/gtest/generated/gmock_main.pc googlemock/gtest/generated/gmock.pc googlemock/gtest/generated/gtest_main.pc googlemock/gtest/generated/gtest.pc $out/lib/pkgconfig
     ln -s $out/lib/libgmock.a $out/lib/libgoogletest.a
     mkdir -p $out/include
     cp -v -r ../googlemock/include/gmock $out/include
