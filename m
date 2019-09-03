From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/81] nix-doc-tools: (JS) redirects old anchors to new locations
Date: Tue, 03 Sep 2019 17:42:57 +0000
Message-ID: <68020.patch.7e1e7e836382@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/7e1e7e8363828b11bcd871b9d96d5666dab32199
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is lacking:

 * Indexing the anchors/location pairs
---
 pkgs/tools/misc/nix-doc-tools/docs.js | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/tools/misc/nix-doc-tools/docs.js b/pkgs/tools/misc/nix-doc-tools/docs.js
index 654eef536b55..48ad4d0d3548 100644
--- a/pkgs/tools/misc/nix-doc-tools/docs.js
+++ b/pkgs/tools/misc/nix-doc-tools/docs.js
@@ -6,6 +6,8 @@ document.addEventListener("DOMContentLoaded", function(event) {
     // Allows applying rules that would break usability without JS
     $body.classList.add("with-javascript");
 
+    redirectOldAnchor();
+
     // Adds the search engine
     new SearchEngine();
 
@@ -15,6 +17,35 @@ document.addEventListener("DOMContentLoaded", function(event) {
     makeGlobalTOC();
 });
 
+// Given an object where the keys are anchors, and the values
+// are new html location, redirects the user to the expected location.
+const redirectOldAnchor = function() {
+    const location = window.location;
+    // This is only right for as long as the only `index.html` is at the root.
+    // This is an assumption that is right for now.
+    const pathname = window.location.pathname;
+    if (
+        // For development usage, mainly. This is where the assumption will fail.
+        pathname.match(/\/index.html$/) ||
+        // For the nixos.org website
+        // If other deeper index.html files are produced, this check will still be good.
+        pathname.match(/\/manual\/(index.html)?$/)
+    ) {
+        const section = window.location.hash.replace(/^#/, "");
+        const page = window.anchorsIndex && window.anchorsIndex[section];
+        if (page) {
+            const new_pathname = pathname.replace(/(index\.html)?$/, page);
+            const url = [
+                location.protocol, "//",
+                location.host,
+                new_pathname,
+                location.hash
+            ].join("");
+            location.replace(url);
+        }
+    }
+}
+
 // Copies the docbook TOC.
 // The original one will be kept with all non-active nodes closed.
 // The one we copy is the global menu.
