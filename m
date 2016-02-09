From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] Revert "libxml2: Disable bindnow hardening"
Date: Tue, 09 Feb 2016 15:48:17 +0000
Message-ID: <12895.patch.db6c023df0f2@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/db6c023df0f2288fe3811bf14a84deb531e9999f
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 965abb6d54b57b3f4839f9a472f2a60ca2f4de12.
---
 pkgs/development/libraries/libxml2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 1bb487fd8cdf..cac8f10d37aa 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation (rec {
     sha256 = "0bd17g6znn2r98gzpjppsqjg33iraky4px923j3k8kdl8qgy7sad";
   };
 
-  hardeningDisable = [ "bindnow" ];
-
   outputs = [ "out" "doc" ];
 
   buildInputs = stdenv.lib.optional pythonSupport python
