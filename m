From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] allow importGems to override cp args
Date: Fri, 08 Aug 2014 03:25:51 +0000
Message-ID: <3491.patch.f0c0741f22ff@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/f0c0741f22ff145ee388c556b9ba144351244754
X-GitHub-Login: pikajude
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
