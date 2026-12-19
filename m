From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocketchat-desktop: 4.19.5 -> 4.20.0
Date: Sat, 19 Dec 2026 12:19:54 +0000
Message-ID: <604623.patch.7384befd90a0@nixpkgs.nixlore.dev>
In-Reply-To: <604623@nixpkgs.nixlore.dev>
References: <604623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604623/commits/7384befd90a07abc51f07f0403ff35fea8366b45
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/4.20.0
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 0f93838e39d9..bee1dd389e6b 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.19.5";
+  version = "4.20.0";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-zbuws5BMb7SVjxrLuf808/YHc5r8RVnhWg8MhpTX2E8=";
+    hash = "sha256-BhU0nN9xvSgvwO3kIqnf90lqgNcqxN9R+SIALFnIJq8=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/RocketChat/Rocket.Chat.Electron/blob/master/package.json#L187
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-iFLLePb3lL7cBu9E6v3MuwycRwuY/y5f+JXmWpdWqNw=";
+    hash = "sha256-hlkKfm+u9cdQcKKjGwazbbeL5+xbn2O7XJQA0g213eY=";
   };
 
   nativeBuildInputs = [
