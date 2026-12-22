From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] python3Packages.langgraph: 1.2.24 -> 1.3.6
Date: Tue, 22 Dec 2026 23:11:26 +0000
Message-ID: <606194.patch.a5c98c95cbb1@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/a5c98c95cbb1cb88ea44ac129041a096d2346868
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231126.Hwxfis4fvCTiHsfI7StkLLiLPKIVwalw1g_taLRyPCo@z>

---
 pkgs/development/python-modules/langgraph/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index c039dd5f22da..63f920f1e53f 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -41,21 +41,23 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "langgraph";
-  version = "1.2.24";
+  version = "1.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = finalAttrs.version;
-    hash = "sha256-7BJGkeXEMkS5ak+PJeOVUFmdlFShuiyu00efpvDg7Rc=";
+    hash = "sha256-25AKGs6Zy4id30PmuPPg6vQqq1mbHmL6HF6z/yHS53U=";
   };
 
+  postgresqlTestUserOptions = "LOGIN CREATEDB";
+
   postgresqlTestSetupPost = ''
     substituteInPlace tests/conftest_store.py \
-      --replace-fail "DEFAULT_POSTGRES_URI = \"postgres://postgres:postgres@localhost:5442/\"" "DEFAULT_POSTGRES_URI = \"postgres:///$PGDATABASE\""
+      --replace-fail "DEFAULT_POSTGRES_URI = \"postgres://postgres:postgres@localhost:5442/\"" "DEFAULT_POSTGRES_URI = \"postgres:///\""
     substituteInPlace tests/conftest_checkpointer.py \
-      --replace-fail "DEFAULT_POSTGRES_URI = \"postgres://postgres:postgres@localhost:5442/\"" "DEFAULT_POSTGRES_URI = \"postgres:///$PGDATABASE\""
+      --replace-fail "DEFAULT_POSTGRES_URI = \"postgres://postgres:postgres@localhost:5442/\"" "DEFAULT_POSTGRES_URI = \"postgres:///\""
   '';
 
   sourceRoot = "${finalAttrs.src.name}/libs/langgraph";
