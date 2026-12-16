From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hindsight-api-slim: 1.3.0 -> 1.3.2
Date: Wed, 16 Dec 2026 04:50:48 +0000
Message-ID: <603055.patch.357768279acf@nixpkgs.nixlore.dev>
In-Reply-To: <603055@nixpkgs.nixlore.dev>
References: <603055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603055/commits/357768279acf1d54de3234eb090c6f0a8692f542
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Desktop, claude-opus-5-5
---
 pkgs/by-name/hi/hindsight-api-slim/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index 13ed9d2ff4e1..20dcb9b8bc26 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -15,14 +15,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "hindsight-api-slim";
-  version = "1.3.0";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
     repo = "hindsight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a02cE7GOXHuu57XBRFl9Oq5KIW0+/9dm8wo9EmY3pVw=";
+    hash = "sha256-fDQmP7f7MBYgIRxwC6+5JR1ZAh+RQzCdBmoi9S1o9es=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hindsight-api-slim";
@@ -93,6 +93,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       regex
       rich
       sqlalchemy
+      text2date
       toktok-rs
       typer
       urllib3
