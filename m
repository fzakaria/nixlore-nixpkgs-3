From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/81] docs: Add class when JS is active
Date: Tue, 03 Sep 2019 17:42:22 +0000
Message-ID: <68020.patch.f1744239b152@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/f1744239b15287fd34316cd430d7be31c0153443
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/search.js | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
index 2d54c45b907f..af9fe23fdf1f 100644
--- a/doc/doc-support/search.js
+++ b/doc/doc-support/search.js
@@ -1,6 +1,11 @@
 "use strict";
 
 document.addEventListener("DOMContentLoaded", function(event) {
+    const $body = document.body;
+
+    // Allows applying rules that would break usability without JS
+    $body.classList.add("with-javascript");
+
     // Adds the search engine
     new SearchEngine();
 
