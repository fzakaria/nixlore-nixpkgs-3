From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] leancrypto: fix status JSON and cert generator tests
Date: Sat, 12 Dec 2026 15:20:30 +0000
Message-ID: <601400.patch.015806bd7ef7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/015806bd7ef7a206d4fb6931ae78e5e1287e504a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152030.DsObyAr6IHrSTrcaOm8Xeh9LSxHwKw6sFhHXvavqJK4@z>

- `status_tester_json.sh`:
    - upstream patch for `TMPDIR` removal
    - call `$JQ` instead of relying on `PATH`
    - replace `/usr/bin/jq` in `JQ`
- replace `/usr/bin/openssl` in cert gen tests so they aren't skipped

Close #602622 (the PR this got taken from)
---
 .../le/leancrypto/fix-status_tester_json-jq.patch     | 11 +++++++++++
 pkgs/by-name/le/leancrypto/package.nix                | 11 +++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/le/leancrypto/fix-status_tester_json-jq.patch

diff --git a/pkgs/by-name/le/leancrypto/fix-status_tester_json-jq.patch b/pkgs/by-name/le/leancrypto/fix-status_tester_json-jq.patch
new file mode 100644
index 000000000000..3440871a7862
--- /dev/null
+++ b/pkgs/by-name/le/leancrypto/fix-status_tester_json-jq.patch
@@ -0,0 +1,11 @@
+--- a/internal/tests/status_tester_json.sh
++++ b/internal/tests/status_tester_json.sh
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
index 420db118f687..2706c9c9f38d 100644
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
@@ -27,6 +29,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/smuellerDD/leancrypto/commit/5daff8c2cc76c5a032ac8508a34aedaaac29f59e.diff";
       hash = "sha256-UDrfibrnN/PpYpH0a9OjF/mhoutuay2cCjWnetGWSbU=";
     })
+    # Fix status_tester_json.sh removing TMPDIR on exit
+    (fetchpatch {
+      url = "https://github.com/smuellerDD/leancrypto/commit/8ebd3f57d20f420285121b39cd97ef958c9a72fa.diff";
+      hash = "sha256-gsEdGpCRtscUeNSU/AkcaHpiZPczvN+9mBjbmee1qmg=";
+    })
+    ./fix-status_tester_json-jq.patch
   ];
 
   outputs = [
@@ -37,6 +45,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs addon/*.sh apps/tests/*.sh
 
+    substituteInPlace internal/tests/status_tester_json.sh --replace-fail /usr/bin/jq "${lib.getExe jq}"
+    substituteInPlace apps/tests/csr_tester.sh apps/tests/siggen_tester.sh --replace-fail /usr/bin/openssl "${lib.getExe openssl}"
+
     # remove GPLv2 code that shouldn't be used for userspace builds
     # https://github.com/smuellerDD/leancrypto/blob/8920e81b57504bf7504238bcb148f4abc12ae39b/LICENSE
     rm internal/api/errno_private.h internal/api/errno_private-base.h
