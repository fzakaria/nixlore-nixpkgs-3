From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/71] allow importGems to override cp args
Date: Sun, 26 Oct 2014 20:10:53 +0000
Message-ID: <4677.patch.c694425a0300@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/c694425a0300e200f12aa490bf32bf209117f3c0
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index fa573a0ce953..cd5ba0b32130 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -17,8 +17,9 @@ let
 self = rec {
   inherit buildRubyGem;
 
-  # import an attrset full of gems, then override necessary gems
-  importGems = file: (callPackage file { inherit buildRubyGem; rubyLibs = self; });
+  # import an attrset full of gems, then override badly behaved ones
+  importGems = file: args:
+    (callPackage file ({ inherit buildRubyGem; rubyLibs = self; } // args));
 
   ##################################################################
   # stuff EVERYONE needs
