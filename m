From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pinecone: 11.0.0 -> 11.1.0
Date: Mon, 28 Dec 2026 16:19:47 +0000
Message-ID: <608553.patch.657522511c51@nixpkgs.nixlore.dev>
In-Reply-To: <608553@nixpkgs.nixlore.dev>
References: <608553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608553/commits/657522511c51f7d4117493a0500abf4a5a554256
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pinecone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
index 8597db0c2189..1c3ea86b1ba9 100644
--- a/pkgs/development/python-modules/pinecone/default.nix
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "pinecone";
-  version = "11.0.0";
+  version = "11.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pinecone-io";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-QnctOBU3GRZHr8Eh4uhodrEa1c9n6lT9+5Fziz29EU8=";
+    hash = "sha256-OEaDZXXPd2Q7XPRbUTRKLnzKIJ7Fg8SbQKh8Knd8iGY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-kJHekT2F3jeU/4eb4uIGmHKKiLckEUFJ7ingAms6H9s=";
+    hash = "sha256-Ff4/cU9U15VdBX3nvEocbtDugwzij61yNSW9Pum6kzA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
