From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/81] docs: Fix viewport in JS
Date: Tue, 03 Sep 2019 17:42:23 +0000
Message-ID: <68020.patch.e828971e91ce@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/e828971e91ce503ef955222ce3a70dcc23eb9f1f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/search.js | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
index af9fe23fdf1f..76972c07c9c4 100644
--- a/doc/doc-support/search.js
+++ b/doc/doc-support/search.js
@@ -6,6 +6,13 @@ document.addEventListener("DOMContentLoaded", function(event) {
     // Allows applying rules that would break usability without JS
     $body.classList.add("with-javascript");
 
+    // Adds the expected viewport tag dynamically.
+    // This is because the current docbook output will not add one.
+    const metaTag = document.createElement("meta");
+    metaTag.name = "viewport";
+    metaTag.content = "width=device-width, initial-scale=1";
+    document.querySelector("head").appendChild(metaTag);
+
     // Adds the search engine
     new SearchEngine();
 
