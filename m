From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.trio: skip buggy tests with openssl 4.1
Date: Thu, 10 Dec 2026 21:06:10 +0000
Message-ID: <600497.patch.5c352f499ce4@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/5c352f499ce4881c1649fa766c0a09fecc057dfe
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index b5f51f531026..dac9fecbd658 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -93,6 +93,9 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # linters
     "src/trio/_tests/tools/test_gen_exports.py"
+    # tests fail with openssl 4.1, upstream considers this a bug in the tests
+    # https://github.com/python-trio/trio/issues/3608
+    "src/trio/_tests/test_dtls.py"
   ];
 
   meta = {
