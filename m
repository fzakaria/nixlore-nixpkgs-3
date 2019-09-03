From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/81] nix-doc-tools: prefer using querySelector
Date: Tue, 03 Sep 2019 17:42:55 +0000
Message-ID: <68020.patch.4984e2566f3b@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/4984e2566f3bbf78b512d123b96d6e27b1b36668
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/docs.js | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/docs.js b/pkgs/tools/misc/nix-doc-tools/docs.js
index de4b7844b4a7..654eef536b55 100644
--- a/pkgs/tools/misc/nix-doc-tools/docs.js
+++ b/pkgs/tools/misc/nix-doc-tools/docs.js
@@ -20,17 +20,20 @@ document.addEventListener("DOMContentLoaded", function(event) {
 // The one we copy is the global menu.
 const makeGlobalTOC = function () {
     const $body = document.body;
+    
+    // All the different page types in docbook.
+    const PAGE_TYPES = ["section", "chapter", "book"];
 
-    const $candidates = [].concat(
-        Array.from($body.querySelectorAll(".section > .toc")),
-        Array.from($body.querySelectorAll(".chapter > .toc")),
-        Array.from($body.querySelectorAll(".book > .toc"))
+    // Pick the TOC from the page contents.
+    const $candidate = $body.querySelector(
+        PAGE_TYPES.map((type) => "." + type + " > .toc").join(",")
     )
-    if ($candidates.length > 0) {
+
+    if ($candidate) {
         const $global_toc = document.createElement("div");
         $global_toc.id = "global_toc";
 
-        const $toc = $candidates[0].cloneNode(true);
+        const $toc = $candidate.cloneNode(true);
         $global_toc.appendChild($toc);
         $body.append($global_toc);
     }
