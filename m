From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/81] nix-doc-tools: Produce an anchors index
Date: Tue, 03 Sep 2019 17:43:00 +0000
Message-ID: <68020.patch.98eeaebc0a9e@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/98eeaebc0a9e4f83b3bafa09f11fe9dcceb0e328
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the deal with the `cd`??

The filename used in the index are relative to cwd/the given path. This
means that to produce the expected filename associations, we need to be
in the right directory when producing the index.

Alternatively, the indexing tool could have been made to strip the
leading path from the filenames.
---
 pkgs/tools/misc/nix-doc-tools/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 500ee1afb60d..2b8e2c7fd267 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -139,10 +139,15 @@ let
       ./generated/chunk-xhtml.xsl \
       ${combined-file-name}
 
+    (
+    combined="$PWD/${combined-file-name}"
+    cd $output/share/doc/${name}/html/
     docbook-index \
-      ./${combined-file-name} \
-      $output/share/doc/${name}/html/ \
-      $output/share/doc/${name}/html/index.js
+      --anchors \
+      "$combined" \
+      ./ \
+      ./index.js
+    )
 
     # Build the EPUB docs
     mkdir -p "$scratch/epub/OEBPS"
