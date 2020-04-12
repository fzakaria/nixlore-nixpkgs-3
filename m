From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] stdenv: handle `outputs`, `out`, etc., under structured attrs
Date: Sun, 12 Apr 2020 00:44:17 +0000
Message-ID: <85042.patch.b7c25fe4d73e@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/b7c25fe4d73e1fb490004d5d1e10a6b18eea98a8
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This part of the API is designed so that the old-fashioned shell style
works cleanly.  So we can get the full benefits of structured attrs
without breaking compatibility here.
---
 pkgs/stdenv/generic/setup.sh | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 219fa4af7c84..7c08d2a4542c 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -11,7 +11,18 @@ else
     __structuredAttrs=
 fi
 
-: ${outputs:=out}
+# Set up shell-style variables for outputs.
+#
+# Output names are identifiers and values are store paths,
+# so they're all space-free and this style works cleanly.
+if [ -n "$__structuredAttrs" ]; then
+    for outputName in "${!outputs[@]}"; do
+        eval export\ "$outputName"="${outputs[$outputName]}"
+    done
+    export outputs="${!outputs[*]}"
+else
+    : ${outputs:=out}
+fi
 
 
 ######################################################################
