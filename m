From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gnulib: skip localename tests
Date: Thu, 09 May 2019 17:48:46 +0000
Message-ID: <61202.patch.a5999f6ecdb7@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202/commits/a5999f6ecdb7b204241f6a8e0625f817318fe3b3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These break due to default locale not being what gnulib expects.
---
 pkgs/tools/misc/coreutils/default.nix | 5 +++++
 pkgs/tools/misc/findutils/default.nix | 7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index c80bb64d0bbd..cbd958eb27e2 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -47,6 +47,11 @@ stdenv.mkDerivation rec {
 
     sed '2i print "Skipping env -S test";  exit 77;' -i ./tests/misc/env-S.pl
 
+    # Skip default locale tests. These appear to assume that
+    # setlocale(LC_ALL, "") = "C" when the default in Nixpkgs is
+    # "C.UTF-8"
+    echo "int main() { return 77; }" > gnulib-tests/test-localename.c
+
     # these tests fail in the unprivileged nix sandbox (without nix-daemon) as we break posix assumptions
     for f in ./tests/chgrp/{basic.sh,recurse.sh,default-no-deref.sh,no-x.sh,posix-H.sh}; do
       sed '2i echo Skipping chgrp && exit 77' -i "$f"
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 9db66480cb10..26baa106c63e 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -19,6 +19,13 @@ stdenv.mkDerivation rec {
     ./disable-getdtablesize-test.patch
   ];
 
+  postPatch = ''
+    # Skip default locale tests. These appear to assume that
+    # setlocale(LC_ALL, "") = "C" when the default in Nixpkgs is
+    # "C.UTF-8"
+    echo "int main() { return 77; }" > tests/test-localename.c
+  '';
+
   buildInputs = [ coreutils ]; # bin/updatedb script needs to call sort
 
   # Since glibc-2.25 the i686 tests hang reliably right after test-sleep.
