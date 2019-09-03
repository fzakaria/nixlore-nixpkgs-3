From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/81] docs: Add a global menu
Date: Tue, 03 Sep 2019 17:42:24 +0000
Message-ID: <68020.patch.f99447e8db16@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/f99447e8db1684869332a239bccc201433b25487
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/search.js | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
index 76972c07c9c4..fb21d44dd4dd 100644
--- a/doc/doc-support/search.js
+++ b/doc/doc-support/search.js
@@ -18,8 +18,34 @@ document.addEventListener("DOMContentLoaded", function(event) {
 
     // Enhance the navigation
     enhanceNavigation();
+
+    makeGlobalTOC();
 });
 
+// Copies the docbook TOC.
+// The original one will be kept with all non-active nodes closed.
+// The one we copy is the global menu.
+const makeGlobalTOC = function () {
+    const $body = document.body;
+
+    const $candidates = [].concat(
+        Array.from($body.querySelectorAll(".section > .toc")),
+        Array.from($body.querySelectorAll(".chapter > .toc")),
+        Array.from($body.querySelectorAll(".book > .toc"))
+    )
+    if ($candidates.length > 0) {
+        const $global_toc = document.createElement("div");
+        $global_toc.id = "global_toc";
+
+        const $toc = $candidates[0].cloneNode(true);
+        $global_toc.appendChild($toc);
+        $body.append($global_toc);
+    }
+    else {
+        console.warn("Couln't find TOC");
+    }
+}
+
 const enhanceNavigation = function() {
     // Adds a copy of the "up" link to the header
     let up_td = document.querySelector(".navfooter tr:first-child [align=center]").cloneNode(true);
