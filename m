From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] trying to run it through nix
Date: Sat, 14 Jul 2018 01:23:15 +0000
Message-ID: <43507.patch.e550fe1b1a44@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507/commits/e550fe1b1a449476dc6b013188918508a251212b
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bazel/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/bazel/default.nix b/pkgs/test/bazel/default.nix
index 49a3f8f07abc..6ba8e92fa5f2 100644
--- a/pkgs/test/bazel/default.nix
+++ b/pkgs/test/bazel/default.nix
@@ -3,7 +3,10 @@
 stdenv.mkDerivation rec {
   name = "bazel-test";
 
-  buildInputs = with pkgs; [ bazel python2Full python3Full ];
+  # Getting the error:
+  # /tmp/.bazel-619/.bazel/962e61887c2adf20fb3a0a8cd817313c/execroot/nix_test/bazel-out/host/bin/external/bazel_gazelle/cmd/gazelle/linux_amd64_stripped/gazelle: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
+  # TODO: fix this!
+  buildInputs = with pkgs; [ bazel python2Full python3Full git cacert ];
 
   src = ./.;
 
@@ -15,7 +18,12 @@ stdenv.mkDerivation rec {
 
     export TMPDIR=/tmp/.bazel-$UID
 
-    printf "running bazel //:gazelle... " >&2
-    bazel --output_user_root=$TMPDIR/.bazel run //:gazelle
+    echo "startup --batch --output_user_root=$TMPDIR/.bazel" > .bazelrc
+
+    printf "running bazel run //:gazelle " >&2
+    bazel run //:gazelle
+
+    printf "running bazel test //... " >&2
+    bazel test //...
   '';
 }
