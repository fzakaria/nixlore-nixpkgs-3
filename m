From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib: basic tests for lib.versions
Date: Tue, 24 Sep 2019 09:32:39 +0000
Message-ID: <69345.patch.2d4352b1ae57@nixpkgs.nixlore.dev>
In-Reply-To: <69345@nixpkgs.nixlore.dev>
References: <69345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69345/commits/2d4352b1ae57a06670b451f1b4426beff9796628
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d8f412d3fc49..e5d76d4e57b7 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -102,6 +102,21 @@ runTests {
     expected = [ "2001" "db8" "0" "0042" "" "8a2e" "370" "" ];
   };
 
+  testSplitVersionSingle = {
+    expr = versions.splitVersion "1";
+    expected = [ "1" ];
+  };
+
+  testSplitVersionDouble = {
+    expr = versions.splitVersion "1.2";
+    expected = [ "1" "2" ];
+  };
+
+  testSplitVersionTriple = {
+    expr = versions.splitVersion "1.2.3";
+    expected = [ "1" "2" "3" ];
+  };
+
   testIsStorePath =  {
     expr =
       let goodPath =
