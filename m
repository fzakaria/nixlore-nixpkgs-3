From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] Revert "php: enable PIE hardening"
Date: Tue, 09 Feb 2016 15:48:16 +0000
Message-ID: <12895.patch.df72d621f153@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/df72d621f15373de4670a6ee4828e20734323ca2
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fb57bfbd4f66943b59ed67499aa8cb0c8f4f9e6f.
---
 pkgs/development/interpreters/php/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index c890a3fc90f4..cec808ff862f 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -249,7 +249,6 @@ let
         calendarSupport = config.php.calendar or true;
       };
 
-      hardeningEnable = [ "pie" ];
       hardeningDisable = [ "bindnow" ];
 
       configurePhase = ''
