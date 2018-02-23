From: "Luka Blaskovic" <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hydra: use latest available aws-sdk-cpp version
Date: Fri, 23 Feb 2018 15:35:14 +0000
Message-ID: <35400.patch.290c56e0217b@nixpkgs.nixlore.dev>
In-Reply-To: <35400@nixpkgs.nixlore.dev>
References: <35400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35400/commits/290c56e0217bef156fad53f632c6611528a59aed
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After examination of edolstra's aws-sdk-cpp "local" branch:
https://github.com/edolstra/aws-sdk-cpp/commits/local

Only bf5ef0cab4221c0fab0a9c71b180462e08d92dcf patch is not in upstream,
which changes logging to stderr, now we hotpatch this before building.
---
 pkgs/development/tools/misc/hydra/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index 613a4fec8530..e5b9a2001ba6 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -83,12 +83,10 @@ in releaseTools.nixBuild rec {
         apis = ["s3"];
         customMemoryManagement = false;
       }) (attrs: {
-        src = fetchFromGitHub {
-          owner = "edolstra";
-          repo = "aws-sdk-cpp";
-          rev = "local";
-          sha256 = "1vhgsxkhpai9a7dk38q4r239l6dsz2jvl8hii24c194lsga3g84h";
-        };
+        patchPhase = ''
+          substituteInPlace aws-cpp-sdk-core/source/utils/logging/ConsoleLogSystem.cpp \
+            --replace "std::cout" "std::cerr"
+        '';
       }))
     ];
 
