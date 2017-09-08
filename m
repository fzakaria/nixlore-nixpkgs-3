From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] Revert "php: Add a dev output"
Date: Fri, 08 Sep 2017 16:05:09 +0000
Message-ID: <29124.patch.6c36f10bb0a9@nixpkgs.nixlore.dev>
In-Reply-To: <29124@nixpkgs.nixlore.dev>
References: <29124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29124/commits/6c36f10bb0a9a0718641d44fa461fe0b56d74d4b
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bccb9366a76f173966ee8ce7054130207d2b2eb8.

This breaks phpPackages.*

cc @edolstra
---
 pkgs/development/interpreters/php/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index c3f56b4c6649..7b1379ae6d7c 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -308,8 +308,6 @@ let
 
       stripDebugList = "bin sbin lib modules";
 
-      outputs = [ "out" "dev" ];
-
     });
 
 in {
