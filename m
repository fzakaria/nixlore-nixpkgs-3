From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/81] docs: The TOC is togglable and hidden by default on narrow widths
Date: Tue, 03 Sep 2019 17:42:59 +0000
Message-ID: <68020.patch.6915c7e7b692@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/6915c7e7b692968b15d77a016d6574bb49660acf
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/docs.js         |   6 +-
 .../misc/nix-doc-tools/styles/float-toc.less  | 224 ++++++++++--------
 2 files changed, 130 insertions(+), 100 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/docs.js b/pkgs/tools/misc/nix-doc-tools/docs.js
index 9b6108e39019..b244d8052852 100644
--- a/pkgs/tools/misc/nix-doc-tools/docs.js
+++ b/pkgs/tools/misc/nix-doc-tools/docs.js
@@ -71,11 +71,11 @@ const makeGlobalTOC = function () {
         $expando.innerText = "Toggle table of contents";
         $expando.classList.add("toc-expando");
         $expando.addEventListener("click", (event) => {
-            if ($body.classList.contains("toc-hidden")) {
-                $body.classList.remove("toc-hidden");
+            if ($body.classList.contains("toc-toggle")) {
+                $body.classList.remove("toc-toggle");
             }
             else {
-                $body.classList.add("toc-hidden");
+                $body.classList.add("toc-toggle");
             }
         });
         $global_toc.appendChild($expando);
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less b/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less
index 97a0fac3bb1d..9b189892331a 100644
--- a/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less
+++ b/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less
@@ -9,125 +9,145 @@
 
 @__toc-vw: @toc-size * 1vw;
 
-// Enables only where it makes sense.
-#screen-sm-min({
-	#global_toc {
-		@_indent: @gutter/2;
+// Why is the toggle class `toc-toggle` rather than `toc-hidden` or a more
+// meaningful one?
+//
+// Simple! The toggle state is different depending on the width of the display!
+// The initial state on narrow display is to *hide* the TOC.
+// The initial state on wide displat is to *show* the TOC.
+// It is assumed that we don't want to detect the width at load to set an
+// initial state. (We don't.)
+// The *only* drawback of having this inverted toggle state is that on
+// transition from a wide window with the TOC hidden, to a narrow window, the
+// TOC will show up, and vice versa, on transition from a narrow window with
+// the TOC, to a wide window, the TOC will scurry away.
+// It is fixed by the user toggling the TOC.
+// It is much less fraught with peril than trying to guesstimate the initial
+// state in JavaScript.
+
+#global_toc {
+    @_indent: @gutter/2;
+
+    position: fixed;
+    top: @header-height;
+    @{toc-side}: 0;
+    bottom: 0;
+    background: @toc-color;
 
-		position: fixed;
-		top: @header-height;
-		@{toc-side}: 0;
-		bottom: 0;
-		background: @toc-color;
+    display: flex;
 
-        display: flex;
+    & > .toc {
+        overflow: auto;
+    }
 
-        & > .toc {
-            overflow: auto;
-        }
-        .toc-hidden & > .toc {
-            width: 0;
-        }
+    .toc > p {
+        display: none;
+    }
 
-        .toc > p {
-            display: none;
+    span.current-page {
+        font-weight: bold;
+    }
+
+    li:not(.current-section) ul {
+        display: none;
+    }
+
+    ul, li {
+        list-style-type: none;
+        margin: 0;
+        padding: 0;
+    }
+
+    a {
+        display: block;
+    }
+
+    ul,
+    dl > dt {
+        margin-top: 0;
+        margin-bottom: 0;
+        a {
+            line-height: 2.5;
         }
+    }
+    dl {
+        margin-left: -@gutter;
+        margin-right: -@gutter;
+    }
+    dl > dd {
+        padding-left: @gutter;
+        padding-right: @gutter;
+    }
 
-        span.current-page {
-            font-weight: bold;
+    // Links have padding
+    ul > li,
+    dl > dt {
+        a {
+            padding-left: @gutter;
+            padding-right: @gutter;
         }
+    }
 
-        li:not(.current-section) ul {
+    li.current-section,
+    dl > dd > dl {
+        border-left: @_indent solid @toc-active-color;
+    }
+    // This doesn't play well with single-sub-chapter categories.
+    // It looks weirdly broken while it isn't
+    // li .current-page {
+    //     border-left-color: @color-blue-light;
+    // }
+    .active {
+        background: @toc-active-color;
+    }
+}
+
+body.with-javascript {
+    //.book,
+    .section,
+    .chapter {
+        & > .toc {
             display: none;
         }
+    }
+}
 
-        ul, li {
-            list-style-type: none;
-            margin: 0;
-            padding: 0;
-        }
+body.with-javascript {
+    padding-@{toc-side}: @toc-expando-size + @gutter;
+}
 
-		a {
-			display: block;
-		}
-
-        // // Gumshoe-operated single-page doc TOC.
-		// dl > dd {
-		// 	display: none;
-		// 	&.is-open {
-		// 		display: block;
-		// 	}
-		// }
-
-        ul,
-		dl > dt {
-			margin-top: 0;
-			margin-bottom: 0;
-			a {
-				line-height: 2.5;
-			}
-		}
-		dl {
-			margin-left: -@gutter;
-			margin-right: -@gutter;
-		}
-		dl > dd {
-			padding-left: @gutter;
-			padding-right: @gutter;
-		}
-
-        // Links have padding
-        ul > li,
-		dl > dt {
-			a {
-				padding-left: @gutter;
-				padding-right: @gutter;
-			}
-		}
-
-        li.current-section,
-		dl > dd > dl {
-			border-left: @_indent solid @toc-active-color;
-		}
-        // This doesn't play well with single-sub-chapter categories.
-        // It looks weirdly broken while it isn't
-        // li .current-page {
-        //     border-left-color: @color-blue-light;
-        // }
-		.active {
-			background: @toc-active-color;
-		}
-	}
+#screen-xs-max({
+    #global_toc {
+        max-width: @toc-max-width;
+    }
+
+    body:not(.toc-toggle) #global_toc > .toc {
+        width: 0;
+    }
+});
+
+#screen-sm-min({
+    body.toc-toggle #global_toc > .toc {
+        width: 0;
+    }
 
-	body.with-javascript:not(.toc-hidden) {
+	body.with-javascript:not(.toc-toggle) {
 		padding-@{toc-side}: calc(@__toc-vw + @gutter * 1);
 	}
-	body.with-javascript.toc-hidden {
-		padding-@{toc-side}: @toc-expando-size + @gutter;
-	}
 
-    body:not(.toc-hidden) {
+    body:not(.toc-toggle) {
         #global_toc {
             width: @__toc-vw;
         }
     }
-
-	body.with-javascript {
-        //.book,
-        .section,
-        .chapter {
-            & > .toc {
-                display: none;
-            }
-        }
-	}
 });
+
 #screen-lg-min({
-	body.with-javascript:not(.toc-hidden) {
+	body.with-javascript:not(.toc-toggle) {
 		padding-@{toc-side}: calc(@toc-max-width + @gutter * 1);
 		max-width: @screen-lg;
 	}
-    body:not(.toc-hidden) {
+    body:not(.toc-toggle) {
         #global_toc {
             width: @toc-max-width;
         }
@@ -154,7 +174,6 @@
     }
 
     &::after {
-        content: "«";
         display: block;
         position: absolute;
         top: 50%;
@@ -162,8 +181,19 @@
         right: 0;
         transform: translateY(-50%);
         text-indent: 0;
-        .toc-hidden & {
+
+        // Selects the right symbol depending on the way the TOC toggles.
+        #screen-xs-max({
             content: "»";
-        }
+            .toc-toggle & {
+                content: "«";
+            }
+        });
+        #screen-sm-min({
+            content: "«";
+            .toc-toggle & {
+                content: "»";
+            }
+        });
     }
 }
