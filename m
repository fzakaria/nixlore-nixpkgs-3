From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haxor-news: try to disable tests which seem to depend on network
Date: Wed, 21 Feb 2018 14:00:16 +0000
Message-ID: <35274.patch.9560b320f108@nixpkgs.nixlore.dev>
In-Reply-To: <35274@nixpkgs.nixlore.dev>
References: <35274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35274/commits/9560b320f1084cb472cabe80817dcf5e066845b2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/haxor-news/default.nix | 52 ++++++++++++++++++-
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/haxor-news/default.nix b/pkgs/applications/misc/haxor-news/default.nix
index 076520212aea..d45ff364bbb2 100644
--- a/pkgs/applications/misc/haxor-news/default.nix
+++ b/pkgs/applications/misc/haxor-news/default.nix
@@ -20,10 +20,58 @@ buildPythonApplication rec {
     six
   ];
 
-  checkInputs = [ mock pexpect ];
+  disabledTests = stdenv.lib.concatMapStringsSep " and " (s: "not " + s) [
+    "test_ask"
+    "test_best"
+    "test_hiring"
+    "test_freelance"
+    "test_jobs"
+    "test_new"
+    "test_onion"
+    "test_show"
+    "test_top"
+    "test_user"
+    "test_view"
+    "test_ask"
+    "test_best"
+    "test_format_markdown"
+    "test_headlines_message"
+    "test_hiring_and_freelance"
+    "test_jobs"
+    "test_new"
+    "test_onion"
+    "test_show"
+    "test_top"
+    "test_user"
+    "test_view_setup_query_recent"
+    "test_view_setup_query_unseen"
+    "test_format_comment"
+    "test_format_index_title"
+    "test_format_item"
+    "test_print_comments_unseen"
+    "test_print_comments_unseen_hide_non_matching"
+    "test_print_comments_regex"
+    "test_print_comments_regex_hide_non_matching"
+    "test_print_comments_regex_seen"
+    "test_print_item_not_found"
+    "test_print_items"
+    "test_print_tip_view"
+    "test_match_comment_unseen"
+    "test_match_regex"
+    "test_match_regex_user"
+    "test_match_regex_item"
+    "test_view"
+    "test_view_comments"
+    "test_view_no_url"
+    "test_view_browser_url"
+    "test_view_browser_comments"
+  ];
+
+  checkInputs = [ mock pexpect python.pkgs.pytest ];
 
   checkPhase = ''
-    PATH=$out/bin:$PATH ${python.interpreter} -m unittest discover -s tests -v
+    py.test -k "${disabledTests}"
+    #PATH=$out/bin:$PATH ${python.interpreter} -m unittest discover -s tests -v
   '';
 
   meta = with stdenv.lib; {
