From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] slack-cli: use fetchFromGitHub instead of fetchurl
Date: Wed, 15 Aug 2018 08:57:54 +0000
Message-ID: <45055.patch.ccc8dd222e57@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055/commits/ccc8dd222e574fea27923a4531422ca6d53383df
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/slack-cli/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
index 3acf79932bcd..5af7540a5d7e 100644
--- a/pkgs/tools/networking/slack-cli/default.nix
+++ b/pkgs/tools/networking/slack-cli/default.nix
@@ -2,15 +2,17 @@
 # variable. Using `slack init` will not work because it tries to write
 # to the Nix store.
 
-{ stdenv, lib, fetchurl, makeWrapper, curl, jq }:
+{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, jq }:
 
 stdenv.mkDerivation rec {
   name = "slack-cli";
   version = "0.18.0";
 
-  src = fetchurl {
-    url = "https://github.com/rockymadden/slack-cli/archive/v${version}.tar.gz";
-    sha256 = "0q19l88c1mvnzya58q21pc3v6mff56z43288kzk50000ri286wq2";
+  src = fetchFromGitHub {
+    owner = "rockymadden";
+    repo = "slack-cli";
+    rev = "v${version}";
+    sha256 = "022yr3cpfg0v7cxi62zzk08vp0l3w851qpfh6amyfgjiynnfyddl";
   };
 
   buildInputs = [ makeWrapper ];
