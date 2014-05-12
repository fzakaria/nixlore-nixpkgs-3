From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fetchpatch: Sort/filter patch by filenames.
Date: Mon, 12 May 2014 19:59:24 +0000
Message-ID: <2630.patch.d69861fb96e8@nixpkgs.nixlore.dev>
In-Reply-To: <2630@nixpkgs.nixlore.dev>
References: <2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2630/commits/d69861fb96e86242a62834451e1a49d7c5d2c0e1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This not only sorts the patch but also filters out duplicate files,
currently all uses of fetchpatch lead to the same hashes so they're
already sorted.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/fetchpatch/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index 34bfe1439896..768d173934d5 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -10,9 +10,13 @@
 fetchurl ({
   postFetch = ''
     tmpfile="$TMPDIR/${args.sha256}"
-    "${patchutils}/bin/filterdiff" --strip=${toString stripLen} --clean < "$out" > "$tmpfile"
+    "${patchutils}/bin/lsdiff" "$out" \
+      | sort -u | sed -e 's/[*?]/\\&/g' \
+      | xargs -I{} \
+        "${patchutils}/bin/filterdiff" \
+        --include={} \
+        --strip=${toString stripLen} \
+        --clean "$out" > "$tmpfile"
     mv "$tmpfile" "$out"
   '';
-  #ToDo: maybe script sorting by filename, using 'lsdiff' and 'filterdiff -i'.
 } // args)
-
