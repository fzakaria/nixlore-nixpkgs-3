From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/tests: Add check-eval.nix to run simple tests.
Date: Sun, 04 Mar 2018 11:30:41 +0000
Message-ID: <36287.patch.f1eb2f35a6c0@nixpkgs.nixlore.dev>
In-Reply-To: <36287@nixpkgs.nixlore.dev>
References: <36287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36287/commits/f1eb2f35a6c06c22d5299eb39ab9ce5b88008605
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used by evaluation-only tools to validate tests are still
working.
---
 lib/tests/check-eval.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 lib/tests/check-eval.nix

diff --git a/lib/tests/check-eval.nix b/lib/tests/check-eval.nix
new file mode 100644
index 000000000000..8bd7b605a39b
--- /dev/null
+++ b/lib/tests/check-eval.nix
@@ -0,0 +1,7 @@
+# Throws an error if any of our lib tests fail.
+
+let tests = [ "misc" "systems" ];
+    all = builtins.concatLists (map (f: import (./. + "/${f}.nix")) tests);
+in if all == []
+     then null
+   else throw (builtins.toJSON all)
