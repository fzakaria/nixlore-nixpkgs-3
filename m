From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leancrypto: use TMPDIR removal fix from upstream
Date: Tue, 15 Dec 2026 03:20:45 +0000
Message-ID: <602622.patch.67d0dab97d71@nixpkgs.nixlore.dev>
In-Reply-To: <602622@nixpkgs.nixlore.dev>
References: <602622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602622/commits/67d0dab97d712015d66be8eeda2c75a27d796d9c
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-status_tester_json-jq.patch           | 11 +++++++++
 ...fix-status_tester_json-tmpdir-and-jq.patch | 24 -------------------
 pkgs/by-name/le/leancrypto/package.nix        |  7 +++++-
 3 files changed, 17 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/le/leancrypto/fix-status_tester_json-jq.patch
 delete mode 100644 pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch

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
diff --git a/pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch b/pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch
deleted file mode 100644
index a83d7eccd695..000000000000
--- a/pkgs/by-name/le/leancrypto/fix-status_tester_json-tmpdir-and-jq.patch
+++ /dev/null
@@ -1,24 +0,0 @@
---- a/internal/tests/status_tester_json.sh
-+++ b/internal/tests/status_tester_json.sh
-@@ -28,9 +28,12 @@ then
- 	exit 77
- fi
- 
-+TMPDIR="./tmp.$$.$RANDOM"
-+
- global_failure_count=0
- 
- trap "rm -rf $TMPDIR" 0 1 2 3 15
-+mkdir $TMPDIR
- 
- color()
- {
-@@ -89,7 +92,7 @@ report_result() {
- }
- 
- test_json() {
--	$TESTER | jq ".version"
-+	$TESTER | $JQ ".version"
- 	if [ $? -ne 0 ]
- 	then
- 		echo_fail "Parsing JSON status was unsuccessful"
diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 04e2703ce3e0..2706c9c9f38d 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -29,7 +29,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/smuellerDD/leancrypto/commit/5daff8c2cc76c5a032ac8508a34aedaaac29f59e.diff";
       hash = "sha256-UDrfibrnN/PpYpH0a9OjF/mhoutuay2cCjWnetGWSbU=";
     })
-    ./fix-status_tester_json-tmpdir-and-jq.patch
+    # Fix status_tester_json.sh removing TMPDIR on exit
+    (fetchpatch {
+      url = "https://github.com/smuellerDD/leancrypto/commit/8ebd3f57d20f420285121b39cd97ef958c9a72fa.diff";
+      hash = "sha256-gsEdGpCRtscUeNSU/AkcaHpiZPczvN+9mBjbmee1qmg=";
+    })
+    ./fix-status_tester_json-jq.patch
   ];
 
   outputs = [
