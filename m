From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Haskell: Add psqueues library
Date: Thu, 08 Jan 2015 18:33:03 +0000
Message-ID: <5646.patch.11576bcc93e5@nixpkgs.nixlore.dev>
In-Reply-To: <5646@nixpkgs.nixlore.dev>
References: <5646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5646/commits/11576bcc93e555180e551348c17fabf03e33fc16
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/psqueues/default.nix    | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/psqueues/default.nix

diff --git a/pkgs/development/libraries/haskell/psqueues/default.nix b/pkgs/development/libraries/haskell/psqueues/default.nix
new file mode 100644
index 000000000000..aea7f2f09508
--- /dev/null
+++ b/pkgs/development/libraries/haskell/psqueues/default.nix
@@ -0,0 +1,20 @@
+{ cabal, deepseq, hashable, HUnit, QuickCheck, tagged
+, testFramework, testFrameworkHunit, testFrameworkQuickcheck2
+}:
+
+cabal.mkDerivation (self: {
+  pname = "psqueues";
+  version = "0.1.1.0";
+  sha256 = "1w6i6cl9wfblbg8d06lffh4l5y42li9a27myyvwnzfv86z49s9cb";
+  buildDepends = [ deepseq hashable ];
+  testDepends = [
+    deepseq hashable HUnit QuickCheck tagged testFramework
+    testFrameworkHunit testFrameworkQuickcheck2
+  ];
+  meta = {
+    description = "Pure priority search queues";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
+
