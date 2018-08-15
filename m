From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] slack-cli: add version to name
Date: Wed, 15 Aug 2018 08:57:55 +0000
Message-ID: <45055.patch.838473d3c595@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055/commits/838473d3c595d225d2d5a0dcb36771b834ebb4af
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/slack-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
index 5af7540a5d7e..23131d266558 100644
--- a/pkgs/tools/networking/slack-cli/default.nix
+++ b/pkgs/tools/networking/slack-cli/default.nix
@@ -5,7 +5,7 @@
 { stdenv, lib, fetchFromGitHub, makeWrapper, curl, jq }:
 
 stdenv.mkDerivation rec {
-  name = "slack-cli";
+  name = "slack-cli-${version}";
   version = "0.18.0";
 
   src = fetchFromGitHub {
