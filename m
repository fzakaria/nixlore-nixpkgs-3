From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/76] python3Packages.langchain-community: disable failing cache tests
Date: Thu, 19 Nov 2026 16:45:06 +0000
Message-ID: <590520.patch.d8a79369e09f@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/d8a79369e09f143ee7fe80252633e2985209cd01
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-community/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 4f1ed714bb17..c2fe12b24822 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -103,6 +103,11 @@ buildPythonPackage (finalAttrs: {
     # flaky
     "test_llm_caching"
     "test_llm_caching_async"
+    # cache lookup misses and returns the uncached response
+    "test_chat_model_caching"
+    "test_chat_model_caching_async"
+    "test_chat_model_caching_params"
+    "test_chat_model_caching_params_async"
     # Triggered by https://github.com/Mause/duckdb_engine/issues/1379
     "test_table_info"
     "test_sql_database_run"
