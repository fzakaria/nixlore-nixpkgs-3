From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: Log test errors to stderr during checkPhase
Date: Tue, 28 Feb 2017 00:25:26 +0000
Message-ID: <23255.patch.d348b80f3183@nixpkgs.nixlore.dev>
In-Reply-To: <23255@nixpkgs.nixlore.dev>
References: <23255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23255/commits/d348b80f318388045dc3306a35531b2a7b3b6c4c
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it's difficult or impossible to retrieve them, particularly
from a hydra build.
---
 pkgs/development/tools/build-managers/bazel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 195041f4b28a..65c9480b114f 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -54,8 +54,8 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkPhase = ''
     export TEST_TMPDIR=$(pwd)
-    ./output/bazel test examples/cpp:hello-success_test
-    ./output/bazel test examples/java-native/src/test/java/com/example/myproject:hello
+    ./output/bazel test --test_output=errors examples/cpp:hello-success_test
+    ./output/bazel test --test_output=errors examples/java-native/src/test/java/com/example/myproject:hello
   '';
 
   installPhase = ''
