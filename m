From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/81] docs: Make search togglable
Date: Tue, 03 Sep 2019 17:42:20 +0000
Message-ID: <68020.patch.6f721724438c@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/6f721724438c53a1330f0b171df62f1844a2c264
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/search.js | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
index 4f4692c68a98..3285e68c80cc 100644
--- a/doc/doc-support/search.js
+++ b/doc/doc-support/search.js
@@ -27,6 +27,7 @@ const SearchEngine = function() {
         const root = document.createElement("div");
         root.id = "search-engine";
         root.classList.add("is-loading");
+        root.style.display = "none";
         self.root = root;
 
         // Lazily builds a DOM.
@@ -42,8 +43,36 @@ const SearchEngine = function() {
         self.input = input;
         input.placeholder = "Search the " + getDocumentationTitle() + "...";
         input.addEventListener("keyup", (event) => search(event.target.value));
+
+        // Adds a search icon to the header
+        const icon = document.createElement("td");
+        icon.classList.add("search-engine");
+        icon.innerHTML = `
+            <button>Search</button>
+        `;
+        document.querySelector(".navheader tr:last-child").prepend(icon);
+        const button = icon.querySelector("button");
+        button.addEventListener("click", (event) => {
+            if (root.style.display === "none") {
+                show();
+            }
+            else {
+                hide();
+            }
+        });
     };
 
+    const show = function() {
+        document.body.classList.add("with-search");
+        self.root.style.display = "block";
+        self.input.focus();
+    }
+
+    const hide = function() {
+        document.body.classList.remove("with-search");
+        self.root.style.display = "none";
+    }
+
     const search = function (term) {
         const $results = self.root.querySelector(".results");
         const results = self.index.search(term, cfg);
@@ -67,6 +96,16 @@ const SearchEngine = function() {
             para.innerHTML = makeTeaser(result.doc.body, term.split(" "))
             el.append(para);
 
+            // Clicks the link from the result row.
+            // This way the clickable target is MUCH larger
+            el.addEventListener("click", (event) => {
+                link.click();
+                // We're following an anchor to the current page? close the search!
+                if (window.location.href.split("#")[0] === link.href.split("#")[0]) {
+                    hide();
+                }
+            });
+
             return el;
         }));
         $results.append(resultsList);
