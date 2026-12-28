From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.langchain-openai: disable test that expects httpx type but gets httpx2
Date: Mon, 28 Dec 2026 00:55:44 +0000
Message-ID: <608285.patch.066deb5a39b2@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/066deb5a39b20fb1dd16cc1a0bfe225a20ebdda1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-openai/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index b1f39e40edf8..cd44dcd3e686 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -94,6 +94,10 @@ buildPythonPackage (finalAttrs: {
     "test_loads_openai_chat"
     "test_load_openai_chat"
     "test_format_message_content"
+
+    # Triggers a timeout and expects a specific httpx type in return. We have httpx2.
+    # TypeError: Invalid timeout: expected a number, `None`, a tuple or `httpx2.T...
+    "test_openai_client_caching"
   ];
 
   pythonImportsCheck = [ "langchain_openai" ];
