From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-openai: disable test that expects httpx type but gets httpx2
Date: Sun, 27 Dec 2026 17:34:14 +0000
Message-ID: <608142.patch.066deb5a39b2@nixpkgs.nixlore.dev>
In-Reply-To: <608142@nixpkgs.nixlore.dev>
References: <608142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608142/commits/066deb5a39b20fb1dd16cc1a0bfe225a20ebdda1
X-GitHub-Login: sarahec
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
