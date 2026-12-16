From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pinecone: 10.3.0 -> 11.0.0
Date: Wed, 16 Dec 2026 14:31:49 +0000
Message-ID: <603218.patch.bf1a36da66bb@nixpkgs.nixlore.dev>
In-Reply-To: <603218@nixpkgs.nixlore.dev>
References: <603218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603218/commits/bf1a36da66bbf23f1c6d5d0dcfa43af84e7f9bf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pinecone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
index 0b4f0eca7980..8597db0c2189 100644
--- a/pkgs/development/python-modules/pinecone/default.nix
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "pinecone";
-  version = "10.3.0";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pinecone-io";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-P/lDCfXCmLqQUxkWbH75zKq5XdocLvGIqjiE4dXCpQg=";
+    hash = "sha256-QnctOBU3GRZHr8Eh4uhodrEa1c9n6lT9+5Fziz29EU8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ZCalE4tarPxQ5PpmyK4cQJ6Fet6ljR5m7ha7oaUZZHs=";
+    hash = "sha256-kJHekT2F3jeU/4eb4uIGmHKKiLckEUFJ7ingAms6H9s=";
   };
 
   nativeBuildInputs = with rustPlatform; [
