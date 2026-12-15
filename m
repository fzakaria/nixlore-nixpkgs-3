From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leancrypto: fix status JSON and cert generator tests
Date: Tue, 15 Dec 2026 03:20:44 +0000
Message-ID: <602622.patch.bc3331258e2c@nixpkgs.nixlore.dev>
In-Reply-To: <602622@nixpkgs.nixlore.dev>
References: <602622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602622/commits/bc3331258e2c8444493fe2d03f46788b0313dcaa
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215032044.mjOtGSGTLy-RjUE19VsL6QfPE4lBdlpV9PK-AHaYMPA@z>

- `status_tester_json.sh`:
    - override `TMPDIR` so exit cleanup doesn't delete the build dir
    - call `$JQ` instead of relying on `PATH`
    - replace `/usr/bin/jq` in `JQ`
- replace `/usr/bin/openssl` in cert gen tests so they aren't skipped
---
 ...fix-status_tester_json-tmpdir-and-jq.patch | 24 +++++++++++++++++++
 pkgs/by-name/le/leancrypto/package.nix        |  6 +++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch

diff --git a/pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch b/pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch
new file mode 100644
index 000000000000..a83d7eccd695
--- /dev/null
+++ b/pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch
@@ -0,0 +1,24 @@
+--- a/internal/tests/status_tester_json.sh
++++ b/internal/tests/status_tester_json.sh
+@@ -28,9 +28,12 @@ then
+ 	exit 77
+ fi
+ 
++TMPDIR="./tmp.$$.$RANDOM"
++
+ global_failure_count=0
+ 
+ trap "rm -rf $TMPDIR" 0 1 2 3 15
++mkdir $TMPDIR
+ 
+ color()
+ {
+@@ -89,7 +92,7 @@ report_result() {
+ }
+ 
+ test_json() {
+-	$TESTER | jq ".version"
++	$TESTER | $JQ ".version"
+ 	if [ $? -ne 0 ]
+ 	then
+ 		echo_fail "Parsing JSON status was unsuccessful"
diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 420db118f687..04e2703ce3e0 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -6,6 +6,8 @@
   meson,
   ninja,
   doxygen,
+  jq,
+  openssl,
   # cert generators depend on GPL-2.0-only code, which conflicts with Apache
   withCertGenerators ? false,
 }:
@@ -27,6 +29,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/smuellerDD/leancrypto/commit/5daff8c2cc76c5a032ac8508a34aedaaac29f59e.diff";
       hash = "sha256-UDrfibrnN/PpYpH0a9OjF/mhoutuay2cCjWnetGWSbU=";
     })
+    ./fix-status_tester_json-tmpdir-and-jq.patch
   ];
 
   outputs = [
@@ -37,6 +40,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs addon/*.sh apps/tests/*.sh
 
+    substituteInPlace internal/tests/status_tester_json.sh --replace-fail /usr/bin/jq "${lib.getExe jq}"
+    substituteInPlace apps/tests/csr_tester.sh apps/tests/siggen_tester.sh --replace-fail /usr/bin/openssl "${lib.getExe openssl}"
+
     # remove GPLv2 code that shouldn't be used for userspace builds
     # https://github.com/smuellerDD/leancrypto/blob/8920e81b57504bf7504238bcb148f4abc12ae39b/LICENSE
     rm internal/api/errno_private.h internal/api/errno_private-base.h
