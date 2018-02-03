From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Doxyfile: sort variable names at top of page
Date: Sat, 03 Feb 2018 15:38:08 +0000
Message-ID: <34558.patch.0c3a112f7ee8@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/0c3a112f7ee856f1898a57a5f124f310a39837a4
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Doxyfile | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Doxyfile b/Doxyfile
index 004218f6d66f..b799e8da77b7 100644
--- a/Doxyfile
+++ b/Doxyfile
@@ -26,3 +26,11 @@ HTML_FOOTER            = doxygen/footer.html
 #HTML_EXTRA_STYLESHEET  = doxygen/customdoxygen.css
 #HTML_EXTRA_FILES       = doxygen/doxy-boot.js
 DISABLE_INDEX = YES
+# Maybe include
+# https://github.com/NixOS/nix/blob/e3c19ff9bcbcaf2ec8e7c3d7f964e8d8aefaea43/doc/manual/expressions/builtins.xml
+#    Nix builtins???
+# would show up in search under nix-builtins/replaceStrings
+# which would be referenced by stdenv.lib.replaceStrings
+
+# Sorts members alphabetically. Disable when debugging why Doxygen won't pick up a function.
+SORT_BRIEF_DOCS   = YES
\ No newline at end of file
