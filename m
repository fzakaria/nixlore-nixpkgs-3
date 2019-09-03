From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/81] Stuff from samueldr: hiding irrelevant things (but lol breaks on the root page)
Date: Tue, 03 Sep 2019 17:42:04 +0000
Message-ID: <68020.patch.85d26b2d9389@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/85d26b2d938973799454c87d50aede997c5bcf64
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/doc/style.css b/doc/style.css
index 474dd32e3fb1..0aa270f746c2 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -1,3 +1,12 @@
+/* stuff from samueldr */
+
+.toc li:not(.current-section) > ul {
+    display: none;
+}
+ul.toc > li > ul > li:not(.current-section) {
+    display: none;
+}
+
 /* Copied from http://bakefile.sourceforge.net/, which appears
    licensed under the GNU GPL. */
 
