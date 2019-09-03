From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/81] Expand title and body fields
Date: Tue, 03 Sep 2019 17:42:35 +0000
Message-ID: <68020.patch.f069ea87972c@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/f069ea87972c4d9cfaacb52a7f9aa2c026be0ca5
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/search.js | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/search.js b/pkgs/tools/misc/nix-doc-tools/search.js
index fb21d44dd4dd..e097fa3e5dba 100644
--- a/pkgs/tools/misc/nix-doc-tools/search.js
+++ b/pkgs/tools/misc/nix-doc-tools/search.js
@@ -71,7 +71,16 @@ const SearchEngine = function() {
 
     // http://elasticlunr.com/docs/configuration.js.html
     const cfg = {
-        //fields: {title: {boost: 2}, body: {boost: 1}}
+        fields: {
+            title:{
+                //boost: 2
+                expand: true
+            },
+            body: {
+                //boost: 1
+                expand: true
+            }
+        }
     };
     window.search = this;
 
