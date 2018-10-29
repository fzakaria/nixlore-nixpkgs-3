From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: give details on test failure
Date: Mon, 29 Oct 2018 09:14:31 +0000
Message-ID: <49378.patch.52c529df621e@nixpkgs.nixlore.dev>
In-Reply-To: <49378@nixpkgs.nixlore.dev>
References: <49378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49378/commits/52c529df621e0582a391f068ecef1a1e094075e8
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 913fac6ac128..41eb2f341708 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -2,6 +2,7 @@
 , libtiff, ncurses, pango, pcre, perl, readline, tcl, texLive, tk, xz, zlib
 , less, texinfo, graphviz, icu, pkgconfig, bison, imake, which, jdk, openblas
 , curl, Cocoa, Foundation, libobjc, libcxx, tzdata
+, coreutils
 , withRecommendedPackages ? true
 , enableStrictBarrier ? false
 }:
@@ -68,6 +69,20 @@ stdenv.mkDerivation rec {
   doCheck = true;
   preCheck = "export TZ=CET; bin/Rscript -e 'sessionInfo()'";
 
+  # For some test failures R just lists the test failure in the log without giving
+  # details. That makes debugging hard, so we show the relevant log files on failure.
+  failureHook = ''
+    if [[ -n "$checkTarget" ]]; then # if this is the check phase
+      echo "Some tests failed. Here are the last 100 lines of their outputs:" >&2
+      for f in tests/*.Rout.fail; do
+        echo "====================" >&2
+        echo "$f:" >&2
+        ${coreutils}/bin/tail -n100 "$f" >&2
+      done
+      exit "$exitCode" # $exitCode variable is set before failureHook is called
+    fi
+  '';
+
   enableParallelBuilding = true;
 
   setupHook = ./setup-hook.sh;
