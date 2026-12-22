From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] python3Packages.langgraph: 1.2.24 -> 1.3.5
Date: Tue, 22 Dec 2026 23:11:26 +0000
Message-ID: <606194.patch.109257df3170@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/109257df31706fb20dd7f7e667e25c3ce461c9f2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231126.KPKyKA8Uptkjr7RcAk4uYd7GF0r4dGDbYA3PXvU1BHk@z>

---
 pkgs/development/python-modules/langgraph/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index c039dd5f22da..2dc29298229a 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -41,21 +41,23 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "langgraph";
-  version = "1.2.24";
+  version = "1.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = finalAttrs.version;
-    hash = "sha256-7BJGkeXEMkS5ak+PJeOVUFmdlFShuiyu00efpvDg7Rc=";
+    hash = "sha256-pNGs9q1bD69FdArD5IayPE7rEP1MBub89QlzGFgR4Q8=";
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
